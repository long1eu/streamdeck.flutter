import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Mock Stream Deck WebSocket server for testing the Flutter plugin.
///
/// Sends registration params as CLI args, accepts plugin registration,
/// sends willAppear events for 8 keys + 4 encoders, then interactive
/// events. Saves received setImage base64 PNGs to disk.
Future<void> main() async {
  final port = 28196;
  final pluginUUID = 'com.long1eu.flutter-display';
  final registerEvent = 'registerPlugin';
  final info = jsonEncode({
    'application': {'language': 'en', 'platform': 'mac'},
    'plugin': {'uuid': pluginUUID, 'version': '1.0.0.0'},
    'devicePixelRatio': 2,
    'devices': [
      {
        'id': 'mock-sd-plus',
        'name': 'Stream Deck +',
        'size': {'columns': 4, 'rows': 2},
        'type': 7,
      }
    ],
  });

  print('Starting mock SD server on port $port...');
  final server = await HttpServer.bind(
    InternetAddress.loopbackIPv4,
    port,
  );

  print('Waiting for plugin connection...');
  print(
    '\nLaunch Flutter app with:\n'
    '  flutter run -d macos -- '
    '-port $port '
    '-pluginUUID $pluginUUID '
    '-registerEvent $registerEvent '
    "'-info $info'\n",
  );

  var imageCount = 0;
  var feedbackCount = 0;

  await for (final request in server) {
    if (!WebSocketTransformer.isUpgradeRequest(request)) {
      request.response
        ..statusCode = HttpStatus.notFound
        ..close();
      continue;
    }

    final ws = await WebSocketTransformer.upgrade(request);
    print('Plugin connected!');

    ws.listen(
      (data) {
        if (data is! String) return;
        final msg = jsonDecode(data) as Map<String, dynamic>;
        final event = msg['event'] as String?;

        switch (event) {
          case 'registerPlugin':
            print('Registration received: ${msg['uuid']}');
            _sendWillAppearEvents(ws, pluginUUID);
          case 'setImage':
            imageCount++;
            final ctx = msg['context'] as String?;
            final payload =
                msg['payload'] as Map<String, dynamic>? ?? {};
            final image = payload['image'] as String? ?? '';
            final b64 = image.replaceFirst(
              RegExp(r'^data:image/png;base64,'),
              '',
            );
            final bytes = base64Decode(b64);
            final filename = 'tile_${ctx}_$imageCount.png';
            File(filename).writeAsBytesSync(bytes);
            print(
              'setImage #$imageCount for $ctx: '
              '${bytes.length} bytes -> $filename',
            );
          case 'setFeedback':
            feedbackCount++;
            final ctx = msg['context'] as String?;
            final payload =
                msg['payload'] as Map<String, dynamic>? ?? {};
            for (final entry in payload.entries) {
              final value = entry.value as String? ?? '';
              if (!value.startsWith('data:image')) continue;
              final b64 = value.replaceFirst(
                RegExp(r'^data:image/png;base64,'),
                '',
              );
              final bytes = base64Decode(b64);
              final filename =
                  'feedback_${ctx}_$feedbackCount.png';
              File(filename).writeAsBytesSync(bytes);
              print(
                'setFeedback #$feedbackCount for $ctx '
                '(${entry.key}): '
                '${bytes.length} bytes -> $filename',
              );
            }
          default:
            print('Received: $event');
        }
      },
      onDone: () {
        print(
          '\nPlugin disconnected. '
          'Total: $imageCount images, '
          '$feedbackCount feedback updates.',
        );
        exit(0);
      },
    );

    // After a delay, send some input events
    Future<void>.delayed(const Duration(seconds: 3)).then((_) {
      print('\nSending keyDown at (2, 0)...');
      ws.add(jsonEncode({
        'action': 'com.long1eu.flutter-display.key',
        'event': 'keyDown',
        'context': 'key-2-0',
        'device': 'mock-sd-plus',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': 2, 'row': 0},
          'settings': {},
          'state': 0,
          'isInMultiAction': false,
        },
      }));

      Future<void>.delayed(const Duration(milliseconds: 200))
          .then((_) {
        print('Sending keyUp at (2, 0)...');
        ws.add(jsonEncode({
          'action': 'com.long1eu.flutter-display.key',
          'event': 'keyUp',
          'context': 'key-2-0',
          'device': 'mock-sd-plus',
          'payload': {
            'controller': 'Keypad',
            'coordinates': {'column': 2, 'row': 0},
            'settings': {},
            'state': 0,
            'isInMultiAction': false,
          },
        }));
      });

      Future<void>.delayed(const Duration(seconds: 2)).then((_) {
        print('\nSending touchTap at encoder 1...');
        ws.add(jsonEncode({
          'action': 'com.long1eu.flutter-display.encoder',
          'event': 'touchTap',
          'context': 'enc-1',
          'device': 'mock-sd-plus',
          'payload': {
            'controller': 'Encoder',
            'coordinates': {'column': 1, 'row': 0},
            'hold': false,
            'tapPos': [100, 50],
            'settings': {},
          },
        }));
      });

      Future<void>.delayed(const Duration(seconds: 4)).then((_) {
        print('\nSending dialRotate on encoder 0...');
        ws.add(jsonEncode({
          'action': 'com.long1eu.flutter-display.encoder',
          'event': 'dialRotate',
          'context': 'enc-0',
          'device': 'mock-sd-plus',
          'payload': {
            'controller': 'Encoder',
            'coordinates': {'column': 0, 'row': 0},
            'pressed': false,
            'ticks': 3,
            'settings': {},
          },
        }));
      });
    });
  }
}

void _sendWillAppearEvents(WebSocket ws, String pluginUUID) {
  print('\nSending willAppear for 8 keys...');
  for (var row = 0; row < 2; row++) {
    for (var col = 0; col < 4; col++) {
      ws.add(jsonEncode({
        'action': 'com.long1eu.flutter-display.key',
        'event': 'willAppear',
        'context': 'key-$col-$row',
        'device': 'mock-sd-plus',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': col, 'row': row},
          'settings': {},
          'state': 0,
          'isInMultiAction': false,
        },
      }));
    }
  }

  print('Sending willAppear for 4 encoders...');
  for (var col = 0; col < 4; col++) {
    ws.add(jsonEncode({
      'action': 'com.long1eu.flutter-display.encoder',
      'event': 'willAppear',
      'context': 'enc-$col',
      'device': 'mock-sd-plus',
      'payload': {
        'controller': 'Encoder',
        'coordinates': {'column': col, 'row': 0},
        'settings': {},
        'state': 0,
        'isInMultiAction': false,
      },
    }));
  }
  print('All willAppear events sent (12 total).\n');
}

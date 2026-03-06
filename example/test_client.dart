// Mock Stream Deck WebSocket server for manual testing.
//
// Usage:
//   dart run test_client.dart
//
// Then launch the app with the CLI args printed by this script.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:streamdeck_flutter_example/actions.dart';

const infoJson =
    '{"application":{"language":"en"},"devices":[{"id":"$deviceId",'
    '"name":"Stream Deck +","size":{"columns":4,"rows":2},"type":7}]}';

const pluginUUID = 'eu.long1.flutter.test';
const deviceId = 'FAKE_DEVICE_ID';

void main() async {
  final server = await HttpServer.bind('localhost', 0);
  final port = server.port;
  print('Mock SD server listening on port $port');
  print('');
  print('Launch the app with:');
  print(
    '  flutter run -d macos -- '
    '-port $port '
    '-pluginUUID $pluginUUID '
    '-registerEvent registerPlugin '
    "-info '$infoJson'",
  );
  print('');
  // Machine-readable line for scripts to parse.
  print(
    'DEV_ARGS:-port $port -pluginUUID $pluginUUID '
    '-registerEvent registerPlugin '
    '-info $infoJson',
  );

  server.transform(WebSocketTransformer()).listen((ws) {
    print('[server] Client connected');
    _handleClient(ws);
  });
}

void _handleClient(WebSocket ws) {
  ws.listen((data) {
    if (data is! String) return;
    final msg = jsonDecode(data) as Map<String, dynamic>;
    final event = msg['event'] as String?;

    if (event == 'registerPlugin') {
      print('[server] Plugin registered: ${msg['uuid']}');
      _sendDemoPage(ws);
      return;
    }

    if (event == 'setImage') {
      final ctx = msg['context'] as String?;
      final payload = msg['payload'] as Map<String, dynamic>?;
      final img = payload?['image'] as String? ?? '';
      final len = img.length;
      print('[server] setImage ctx=$ctx payload=${len}chars');
      return;
    }

    if (event == 'setFeedback') {
      final ctx = msg['context'] as String?;
      final payload = msg['payload'] as Map<String, dynamic>?;
      final canvas = payload?['canvas'] as String? ?? '';
      final len = canvas.length;
      print('[server] setFeedback ctx=$ctx payload=${len}chars');
      return;
    }

    if (event == 'setFeedbackLayout') {
      final ctx = msg['context'] as String?;
      final payload = msg['payload'] as Map<String, dynamic>?;
      print(
        '[server] setFeedbackLayout ctx=$ctx '
        'layout=${payload?['layout']}',
      );
      return;
    }

    print('[server] recv: $data');
  });

  _scheduleTestEvents(ws);
}

/// Demo page layout:
///
/// Row 0: [tapper] [tapper] [demo] [demo]
/// Row 1: [tapper] [tapper] [demo] [demo]
/// Enc:   [tapper] [tapper] [tapper] [tapper]
void _sendDemoPage(WebSocket ws) {
  // Row 0-1: tapper keys at (0,0), (1,0), (0,1), (1,1)
  for (var row = 0; row < 2; row++) {
    for (var col = 0; col < 2; col++) {
      _send(ws, {
        'event': 'willAppear',
        'action': actionTapper,
        'context': 'key_${col}_$row',
        'device': deviceId,
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': col, 'row': row},
          'settings': {},
        },
      });
    }
  }

  // Row 0-1: demo keys at (2,0), (3,0), (2,1), (3,1)
  for (var row = 0; row < 2; row++) {
    for (var col = 2; col < 4; col++) {
      _send(ws, {
        'event': 'willAppear',
        'action': actionDemo,
        'context': 'key_${col}_$row',
        'device': deviceId,
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': col, 'row': row},
          'settings': {},
        },
      });
    }
  }

  // Encoders: tapper at all 4 slots
  for (var col = 0; col < 4; col++) {
    _send(ws, {
      'event': 'willAppear',
      'action': actionTapper,
      'context': 'enc_$col',
      'device': deviceId,
      'payload': {
        'controller': 'Encoder',
        'coordinates': {'column': col, 'row': 0},
        'settings': {},
      },
    });
  }

  print(
    '[server] Sent demo page '
    '(4 tapper + 4 demo keys, 4 tapper encoders)',
  );
}

void _scheduleTestEvents(WebSocket ws) {
  // t=3s: dial rotate on tapper encoder 0
  Timer(const Duration(seconds: 3), () {
    print('[server] Dial rotate tapper encoder 0 (+3)');
    _send(ws, {
      'event': 'dialRotate',
      'action': actionTapper,
      'context': 'enc_0',
      'payload': {
        'coordinates': {'column': 0, 'row': 0},
        'ticks': 3,
      },
    });
  });

  // t=5s: tap tapper key (0,0)
  Timer(const Duration(seconds: 5), () {
    print('[server] Tap tapper key (0,0)');
    _tapKey(ws, actionTapper, 'key_0_0', 0, 0);
  });
}

void _tapKey(WebSocket ws, String action, String context, int col, int row) {
  _send(ws, {
    'event': 'keyDown',
    'action': action,
    'context': context,
    'payload': {
      'coordinates': {'column': col, 'row': row},
    },
  });
  Timer(const Duration(milliseconds: 100), () {
    _send(ws, {
      'event': 'keyUp',
      'action': action,
      'context': context,
      'payload': {
        'coordinates': {'column': col, 'row': row},
      },
    });
  });
}

void _send(WebSocket ws, Map<String, dynamic> msg) {
  ws.add(jsonEncode(msg));
}

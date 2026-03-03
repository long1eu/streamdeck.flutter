// Mock Stream Deck WebSocket server for manual testing.
//
// Usage:
//   dart run test_client.dart
//
// Then launch the app with the CLI args printed by this script.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

const pluginUUID = 'eu.long1.flutter.test';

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
    '-info \'{"application":{"language":"en"}}\'',
  );
  print('');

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
      _sendAppearEvents(ws);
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

  // Send test events after a delay.
  _scheduleTestEvents(ws);
}

void _sendAppearEvents(WebSocket ws) {
  // 8 keys (4x2)
  for (var row = 0; row < 2; row++) {
    for (var col = 0; col < 4; col++) {
      _send(ws, {
        'event': 'willAppear',
        'action': 'eu.long1.flutter.tapper',
        'context': 'key_${col}_$row',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': col, 'row': row},
        },
      });
    }
  }

  // 4 encoders
  for (var col = 0; col < 4; col++) {
    _send(ws, {
      'event': 'willAppear',
      'action': 'eu.long1.flutter.tapper',
      'context': 'enc_$col',
      'payload': {
        'controller': 'Encoder',
        'coordinates': {'column': col, 'row': 0},
      },
    });
  }

  print('[server] Sent willAppear for 8 keys + 4 encoders');
}

void _scheduleTestEvents(WebSocket ws) {
  Timer(const Duration(seconds: 3), () {
    print('[server] Sending keyUp on key (2,0) — ADD');
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });

  Timer(const Duration(seconds: 4), () {
    print('[server] Sending keyUp on key (2,0) — ADD');
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });

  Timer(const Duration(seconds: 5), () {
    print('[server] Sending dialRotate on encoder 0 (+3)');
    _send(ws, {
      'event': 'dialRotate',
      'action': 'eu.long1.flutter.tapper',
      'context': 'enc_0',
      'payload': {
        'coordinates': {'column': 0, 'row': 0},
        'ticks': 3,
      },
    });
  });

  Timer(const Duration(seconds: 6), () {
    print('[server] Sending dialRotate on encoder 2 (-5)');
    _send(ws, {
      'event': 'dialRotate',
      'action': 'eu.long1.flutter.tapper',
      'context': 'enc_2',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
        'ticks': -5,
      },
    });
  });

  Timer(const Duration(seconds: 7), () {
    print('[server] Sending keyUp on key (3,0) — RESET');
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'key_3_0',
      'payload': {
        'coordinates': {'column': 3, 'row': 0},
      },
    });
  });
}

void _send(WebSocket ws, Map<String, dynamic> msg) {
  ws.add(jsonEncode(msg));
}

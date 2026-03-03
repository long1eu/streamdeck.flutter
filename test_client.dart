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
      _sendAppearEvents(ws, page: 1);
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

void _sendAppearEvents(WebSocket ws, {required int page}) {
  // 8 keys (4x2)
  for (var row = 0; row < 2; row++) {
    for (var col = 0; col < 4; col++) {
      _send(ws, {
        'event': 'willAppear',
        'action': 'eu.long1.flutter.tapper',
        'context': 'p${page}_key_${col}_$row',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': col, 'row': row},
          'settings': {'page': page, 'label': 'P$page K$col:$row'},
        },
      });
    }
  }

  // 4 encoders
  for (var col = 0; col < 4; col++) {
    _send(ws, {
      'event': 'willAppear',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p${page}_enc_$col',
      'payload': {
        'controller': 'Encoder',
        'coordinates': {'column': col, 'row': 0},
        'settings': {'page': page, 'sensitivity': 5},
      },
    });
  }

  print('[server] Sent willAppear page $page (8 keys + 4 encoders)');
}

void _sendDisappearEvents(WebSocket ws, {required int page}) {
  for (var row = 0; row < 2; row++) {
    for (var col = 0; col < 4; col++) {
      _send(ws, {
        'event': 'willDisappear',
        'action': 'eu.long1.flutter.tapper',
        'context': 'p${page}_key_${col}_$row',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': col, 'row': row},
        },
      });
    }
  }

  for (var col = 0; col < 4; col++) {
    _send(ws, {
      'event': 'willDisappear',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p${page}_enc_$col',
      'payload': {
        'controller': 'Encoder',
        'coordinates': {'column': col, 'row': 0},
      },
    });
  }

  print('[server] Sent willDisappear page $page');
}

void _scheduleTestEvents(WebSocket ws) {
  // t=3s: keyDown + keyUp on ADD key (tap via pointer synthesis)
  Timer(const Duration(seconds: 3), () {
    print('[server] Sending keyDown on key (2,0) — ADD');
    _send(ws, {
      'event': 'keyDown',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });
  Timer(const Duration(milliseconds: 3100), () {
    print('[server] Sending keyUp on key (2,0) — ADD');
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });

  // t=4s: second ADD tap
  Timer(const Duration(seconds: 4), () {
    print('[server] Sending keyDown+keyUp on key (2,0) — ADD');
    _send(ws, {
      'event': 'keyDown',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });
  Timer(const Duration(milliseconds: 4100), () {
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });

  // t=5s: dial rotate
  Timer(const Duration(seconds: 5), () {
    print('[server] Sending dialRotate on encoder 0 (+3)');
    _send(ws, {
      'event': 'dialRotate',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_enc_0',
      'payload': {
        'coordinates': {'column': 0, 'row': 0},
        'ticks': 3,
      },
    });
  });

  // t=6s: didReceiveSettings on key (0,0)
  Timer(const Duration(seconds: 6), () {
    print('[server] Sending didReceiveSettings on key (0,0)');
    _send(ws, {
      'event': 'didReceiveSettings',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_0_0',
      'payload': {
        'coordinates': {'column': 0, 'row': 0},
        'settings': {'page': 1, 'label': 'UPDATED'},
      },
    });
  });

  // t=7s: RESET tap
  Timer(const Duration(seconds: 7), () {
    print('[server] Sending keyDown+keyUp on key (3,0) — RESET');
    _send(ws, {
      'event': 'keyDown',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_3_0',
      'payload': {
        'coordinates': {'column': 3, 'row': 0},
      },
    });
  });
  Timer(const Duration(milliseconds: 7100), () {
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p1_key_3_0',
      'payload': {
        'coordinates': {'column': 3, 'row': 0},
      },
    });
  });

  // t=9s: page switch — disappear page 1, appear page 2
  Timer(const Duration(seconds: 9), () {
    print('[server] === PAGE SWITCH: 1 → 2 ===');
    _sendDisappearEvents(ws, page: 1);
  });
  Timer(const Duration(milliseconds: 9200), () {
    _sendAppearEvents(ws, page: 2);
  });

  // t=11s: tap ADD on page 2 to verify new contexts work
  Timer(const Duration(seconds: 11), () {
    print('[server] Sending keyDown+keyUp on page 2 key (2,0)');
    _send(ws, {
      'event': 'keyDown',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p2_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });
  Timer(const Duration(milliseconds: 11100), () {
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p2_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });

  // t=13s: mixed page — only 3 keys + 2 encoders belong to us
  Timer(const Duration(seconds: 13), () {
    print('[server] === PAGE SWITCH: 2 → 3 (mixed) ===');
    _sendDisappearEvents(ws, page: 2);
  });
  Timer(const Duration(milliseconds: 13200), () {
    _sendMixedAppearEvents(ws, page: 3);
  });

  // t=15s: tap on mixed page key (0,0) — counter display
  Timer(const Duration(seconds: 15), () {
    print('[server] Sending keyDown+keyUp on page 3 key (2,0)');
    _send(ws, {
      'event': 'keyDown',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p3_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });
  Timer(const Duration(milliseconds: 15100), () {
    _send(ws, {
      'event': 'keyUp',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p3_key_2_0',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
      },
    });
  });
}

/// Sends willAppear for only some slots — simulates a page where
/// other plugins own the remaining keys/encoders.
void _sendMixedAppearEvents(WebSocket ws, {required int page}) {
  // Only 3 keys: (0,0), (2,0), (1,1)
  const slots = [(0, 0), (2, 0), (1, 1)];
  for (final (col, row) in slots) {
    _send(ws, {
      'event': 'willAppear',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p${page}_key_${col}_$row',
      'payload': {
        'controller': 'Keypad',
        'coordinates': {'column': col, 'row': row},
        'settings': {'page': page, 'label': 'P$page K$col:$row'},
      },
    });
  }

  // Only 2 encoders: 0 and 3
  for (final col in [0, 3]) {
    _send(ws, {
      'event': 'willAppear',
      'action': 'eu.long1.flutter.tapper',
      'context': 'p${page}_enc_$col',
      'payload': {
        'controller': 'Encoder',
        'coordinates': {'column': col, 'row': 0},
        'settings': {'page': page, 'sensitivity': 5},
      },
    });
  }

  print(
    '[server] Sent willAppear page $page '
    '(3 keys + 2 encoders — mixed)',
  );
}

void _send(WebSocket ws, Map<String, dynamic> msg) {
  ws.add(jsonEncode(msg));
}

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
/// Row 0: [tapper:counter] [tapper:SUB] [stopwatch] [dice]
/// Row 1: [clock]          [clock]      [system]    [system]
/// Enc:   [tapper:VOL]     [stopwatch]  [system]    [tapper:MIC]
void _sendDemoPage(WebSocket ws) {
  // Row 0: tapper keys at (0,0) and (1,0)
  for (var col = 0; col < 2; col++) {
    _send(ws, {
      'event': 'willAppear',
      'action': actionTapper,
      'context': 'key_${col}_0',
      'device': deviceId,
      'payload': {
        'controller': 'Keypad',
        'coordinates': {'column': col, 'row': 0},
        'settings': {
          'role': col == 0 ? 'counter' : 'sub',
          'icon': col == 0 ? null : 'remove',
          'label': col == 0 ? null : 'SUB',
        },
      },
    });
  }

  // Row 0: stopwatch at (2,0)
  _send(ws, {
    'event': 'willAppear',
    'action': actionStopwatch,
    'context': 'key_2_0',
    'device': deviceId,
    'payload': {
      'controller': 'Keypad',
      'coordinates': {'column': 2, 'row': 0},
      'settings': {},
    },
  });

  // Row 0: dice at (3,0)
  _send(ws, {
    'event': 'willAppear',
    'action': actionDice,
    'context': 'key_3_0',
    'device': deviceId,
    'payload': {
      'controller': 'Keypad',
      'coordinates': {'column': 3, 'row': 0},
      'settings': {},
    },
  });

  // Row 1: clock at (0,1) and (1,1)
  for (var col = 0; col < 2; col++) {
    _send(ws, {
      'event': 'willAppear',
      'action': actionClock,
      'context': 'key_${col}_1',
      'device': deviceId,
      'payload': {
        'controller': 'Keypad',
        'coordinates': {'column': col, 'row': 1},
        'settings': {},
      },
    });
  }

  // Row 1: system at (2,1) CPU and (3,1) MEM
  for (var col = 2; col < 4; col++) {
    _send(ws, {
      'event': 'willAppear',
      'action': actionSystem,
      'context': 'key_${col}_1',
      'device': deviceId,
      'payload': {
        'controller': 'Keypad',
        'coordinates': {'column': col, 'row': 1},
        'settings': {'metric': col == 2 ? 'cpu' : 'mem'},
      },
    });
  }

  // Encoders: tapper at 0, stopwatch at 1, system at 2, tapper at 3
  _send(ws, {
    'event': 'willAppear',
    'action': actionTapper,
    'context': 'enc_0',
    'device': deviceId,
    'payload': {
      'controller': 'Encoder',
      'coordinates': {'column': 0, 'row': 0},
      'settings': {},
    },
  });
  _send(ws, {
    'event': 'willAppear',
    'action': actionStopwatch,
    'context': 'enc_1',
    'device': deviceId,
    'payload': {
      'controller': 'Encoder',
      'coordinates': {'column': 1, 'row': 0},
      'settings': {},
    },
  });
  _send(ws, {
    'event': 'willAppear',
    'action': actionSystem,
    'context': 'enc_2',
    'device': deviceId,
    'payload': {
      'controller': 'Encoder',
      'coordinates': {'column': 2, 'row': 0},
      'settings': {},
    },
  });
  _send(ws, {
    'event': 'willAppear',
    'action': actionTapper,
    'context': 'enc_3',
    'device': deviceId,
    'payload': {
      'controller': 'Encoder',
      'coordinates': {'column': 3, 'row': 0},
      'settings': {},
    },
  });

  print(
    '[server] Sent demo page '
    '(2 tapper + 1 stopwatch + 1 dice keys, '
    '2 clock + 2 system keys, '
    '2 tapper + 1 stopwatch + 1 system encoders)',
  );
}

void _scheduleTestEvents(WebSocket ws) {
  // t=3s: tap SUB key (1,0)
  Timer(const Duration(seconds: 3), () {
    print('[server] Tap SUB key (1,0)');
    _tapKey(ws, actionTapper, 'key_1_0', 1, 0);
  });

  // t=4s: tap stopwatch key (2,0) — start
  Timer(const Duration(seconds: 4), () {
    print('[server] Tap stopwatch key (2,0) — start');
    _tapKey(ws, actionStopwatch, 'key_2_0', 2, 0);
  });

  // t=5s: dial rotate on tapper encoder 0
  Timer(const Duration(seconds: 5), () {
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

  // t=6s: tap dice key (3,0) — roll
  Timer(const Duration(seconds: 6), () {
    print('[server] Tap dice key (3,0) — roll');
    _tapKey(ws, actionDice, 'key_3_0', 3, 0);
  });

  // t=7s: dial down on stopwatch encoder — toggle (stop)
  Timer(const Duration(seconds: 7), () {
    print('[server] Dial down stopwatch encoder 1 — stop');
    _send(ws, {
      'event': 'dialDown',
      'action': actionStopwatch,
      'context': 'enc_1',
      'payload': {
        'coordinates': {'column': 1, 'row': 0},
      },
    });
  });
  Timer(const Duration(milliseconds: 7100), () {
    _send(ws, {
      'event': 'dialUp',
      'action': actionStopwatch,
      'context': 'enc_1',
      'payload': {
        'coordinates': {'column': 1, 'row': 0},
      },
    });
  });

  // t=8s: dial rotate on stopwatch encoder — reset
  Timer(const Duration(seconds: 8), () {
    print('[server] Dial rotate stopwatch encoder 1 — reset');
    _send(ws, {
      'event': 'dialRotate',
      'action': actionStopwatch,
      'context': 'enc_1',
      'payload': {
        'coordinates': {'column': 1, 'row': 0},
        'ticks': 1,
      },
    });
  });

  // t=9s: touch tap on system encoder — refresh
  Timer(const Duration(seconds: 9), () {
    print('[server] Touch tap system encoder 2 — refresh');
    _send(ws, {
      'event': 'touchTap',
      'action': actionSystem,
      'context': 'enc_2',
      'payload': {
        'coordinates': {'column': 2, 'row': 0},
        'tapPos': [100, 50],
      },
    });
  });

  // t=10s: tap dice again
  Timer(const Duration(seconds: 10), () {
    print('[server] Tap dice key (3,0) — roll again');
    _tapKey(ws, actionDice, 'key_3_0', 3, 0);
  });
}

void _tapKey(
  WebSocket ws,
  String action,
  String context,
  int col,
  int row,
) {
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

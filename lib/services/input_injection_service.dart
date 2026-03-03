import 'package:flutter/gestures.dart';

/// Stream Deck + layout constants.
///
/// Keys: 4 columns x 2 rows, each 144x144 logical px.
/// Encoders: 4 slots below keys, each 200x100 logical px
/// touch strip, offset at y = 288 (2 rows * 144).
class StreamDeckLayout {
  static const int keyCols = 4;
  static const int keyRows = 2;
  static const double keySize = 144;
  static const double encoderWidth = 200;
  static const double encoderHeight = 100;
  static const double encoderTop = keyRows * keySize;
}

class InputInjectionService {
  int _pointerId = 0;
  bool _pointerDown = false;

  void handleStreamDeckEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    if (event == null) return;

    final payload =
        msg['payload'] as Map<String, dynamic>? ?? {};

    switch (event) {
      case 'keyDown':
        _handleKeyDown(payload);
      case 'keyUp':
        _handleKeyUp(payload);
      case 'touchTap':
        _handleTouchTap(payload);
      case 'dialRotate':
        _handleDialRotate(payload);
      case 'dialDown':
        _handleDialDown(payload);
      case 'dialUp':
        _handleDialUp(payload);
    }
  }

  void _handleKeyDown(Map<String, dynamic> payload) {
    final pos = _keyCenter(payload);
    if (pos == null) return;
    _injectDown(pos);
  }

  void _handleKeyUp(Map<String, dynamic> payload) {
    final pos = _keyCenter(payload);
    if (pos == null) return;
    _injectUp(pos);
  }

  void _handleTouchTap(Map<String, dynamic> payload) {
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final tapPos = payload['tapPos'] as List<dynamic>?;

    final double x;
    final double y;
    if (tapPos != null && tapPos.length >= 2) {
      x = col * StreamDeckLayout.encoderWidth +
          (tapPos[0] as num).toDouble();
      y = StreamDeckLayout.encoderTop +
          (tapPos[1] as num).toDouble();
    } else {
      x = col * StreamDeckLayout.encoderWidth +
          StreamDeckLayout.encoderWidth / 2;
      y = StreamDeckLayout.encoderTop +
          StreamDeckLayout.encoderHeight / 2;
    }

    final pos = Offset(x, y);
    _injectDown(pos);
    _injectUp(pos);
  }

  void _handleDialRotate(Map<String, dynamic> payload) {
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final ticks = (payload['ticks'] as num?)?.toInt() ?? 0;
    if (ticks == 0) return;

    final x = col * StreamDeckLayout.encoderWidth +
        StreamDeckLayout.encoderWidth / 2;
    final y = StreamDeckLayout.encoderTop +
        StreamDeckLayout.encoderHeight / 2;

    GestureBinding.instance.handlePointerEvent(
      PointerScrollEvent(
        position: Offset(x, y),
        scrollDelta: Offset(0, ticks * -20.0),
      ),
    );
  }

  void _handleDialDown(Map<String, dynamic> payload) {
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final pos = Offset(
      col * StreamDeckLayout.encoderWidth +
          StreamDeckLayout.encoderWidth / 2,
      StreamDeckLayout.encoderTop +
          StreamDeckLayout.encoderHeight / 2,
    );
    _injectDown(pos);
  }

  void _handleDialUp(Map<String, dynamic> payload) {
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final pos = Offset(
      col * StreamDeckLayout.encoderWidth +
          StreamDeckLayout.encoderWidth / 2,
      StreamDeckLayout.encoderTop +
          StreamDeckLayout.encoderHeight / 2,
    );
    _injectUp(pos);
  }

  Offset? _keyCenter(Map<String, dynamic> payload) {
    final coords =
        payload['coordinates'] as Map<String, dynamic>?;
    if (coords == null) return null;
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final row = (coords['row'] as num?)?.toInt() ?? 0;
    return Offset(
      col * StreamDeckLayout.keySize +
          StreamDeckLayout.keySize / 2,
      row * StreamDeckLayout.keySize +
          StreamDeckLayout.keySize / 2,
    );
  }

  void _injectDown(Offset position) {
    if (_pointerDown) return;
    _pointerDown = true;
    _pointerId++;
    GestureBinding.instance.handlePointerEvent(
      PointerDownEvent(
        pointer: _pointerId,
        position: position,
      ),
    );
  }

  void _injectUp(Offset position) {
    if (!_pointerDown) return;
    _pointerDown = false;
    GestureBinding.instance.handlePointerEvent(
      PointerUpEvent(
        pointer: _pointerId,
        position: position,
      ),
    );
  }
}

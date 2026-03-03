import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/services/frame_capture_service.dart';
import 'package:flutter_remote_display/services/stream_deck_layout.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';

/// Provides [StreamDeckClient] and [FrameCaptureService] to the widget
/// tree. [StreamDeckKey] and [StreamDeckDial] use this to subscribe to
/// events and trigger frame captures.
class StreamDeckScope extends InheritedWidget {
  const StreamDeckScope({
    super.key,
    required this.client,
    required this.captureService,
    required super.child,
  });

  final StreamDeckClient client;
  final FrameCaptureService captureService;

  static StreamDeckScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<StreamDeckScope>();
    assert(scope != null, 'No StreamDeckScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(StreamDeckScope oldWidget) =>
      client != oldWidget.client ||
      captureService != oldWidget.captureService;
}

int _nextPointer = 1;

/// A single key on the Stream Deck grid.
///
/// Positions itself inside a [Stack] based on (col, row). Subscribes
/// to [StreamDeckClient.events] and synthesises [PointerDownEvent] /
/// [PointerUpEvent] so the [child] can use standard [GestureDetector]
/// callbacks (onTap, onLongPress, etc.).
class StreamDeckKey extends StatefulWidget {
  const StreamDeckKey({
    super.key,
    required this.col,
    required this.row,
    this.onSettings,
    required this.child,
  });

  final int col;
  final int row;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final Widget child;

  @override
  State<StreamDeckKey> createState() => _StreamDeckKeyState();
}

class _StreamDeckKeyState extends State<StreamDeckKey> {
  StreamSubscription<Map<String, dynamic>>? _sub;
  int? _activePointer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sub?.cancel();
    final scope = StreamDeckScope.of(context);
    _sub = scope.client.events.listen(_onEvent);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _onEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload =
        msg['payload'] as Map<String, dynamic>? ?? {};
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;
    final row = (coords['row'] as num?)?.toInt() ?? 0;

    if (col != widget.col || row != widget.row) return;

    switch (event) {
      case 'keyDown':
        _injectPointerDown();
      case 'keyUp':
        _injectPointerUp();
      case 'willAppear':
      case 'didReceiveSettings':
        final settings =
            payload['settings'] as Map<String, dynamic>? ?? {};
        widget.onSettings?.call(settings);
    }
  }

  void _injectPointerDown() {
    final pointer = _nextPointer++;
    _activePointer = pointer;
    final center = _keyCenter();
    GestureBinding.instance.handlePointerEvent(
      PointerDownEvent(
        pointer: pointer,
        position: center,
        kind: PointerDeviceKind.touch,
      ),
    );
    _requestFrame();
  }

  void _injectPointerUp() {
    final pointer = _activePointer;
    if (pointer == null) return;
    _activePointer = null;
    final center = _keyCenter();
    GestureBinding.instance.handlePointerEvent(
      PointerUpEvent(
        pointer: pointer,
        position: center,
        kind: PointerDeviceKind.touch,
      ),
    );
    _requestFrame();
  }

  Offset _keyCenter() {
    final origin =
        StreamDeckLayout.keyOrigin(widget.col, widget.row);
    return origin +
        const Offset(
          StreamDeckLayout.keySize / 2,
          StreamDeckLayout.keySize / 2,
        );
  }

  void _requestFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      StreamDeckScope.of(context).captureService.requestFrame();
    });
  }

  @override
  Widget build(BuildContext context) {
    final origin =
        StreamDeckLayout.keyOrigin(widget.col, widget.row);
    return Positioned(
      left: origin.dx,
      top: origin.dy,
      width: StreamDeckLayout.keySize,
      height: StreamDeckLayout.keySize,
      child: widget.child,
    );
  }
}

/// A single encoder/dial slot on the Stream Deck touchscreen strip.
///
/// Positions itself inside a [Stack] based on column index. Subscribes
/// to [StreamDeckClient.events] and calls the matching callback when
/// events arrive.
class StreamDeckDial extends StatefulWidget {
  const StreamDeckDial({
    super.key,
    required this.col,
    this.onDialRotate,
    this.onDialDown,
    this.onDialUp,
    this.onTouchTap,
    this.onSettings,
    required this.child,
  });

  final int col;
  final ValueChanged<int>? onDialRotate;
  final VoidCallback? onDialDown;
  final VoidCallback? onDialUp;
  final ValueChanged<Offset>? onTouchTap;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final Widget child;

  @override
  State<StreamDeckDial> createState() => _StreamDeckDialState();
}

class _StreamDeckDialState extends State<StreamDeckDial> {
  StreamSubscription<Map<String, dynamic>>? _sub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sub?.cancel();
    final scope = StreamDeckScope.of(context);
    _sub = scope.client.events.listen(_onEvent);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _onEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload =
        msg['payload'] as Map<String, dynamic>? ?? {};
    final coords =
        payload['coordinates'] as Map<String, dynamic>? ?? {};
    final col = (coords['column'] as num?)?.toInt() ?? 0;

    if (col != widget.col) return;

    switch (event) {
      case 'dialRotate':
        final ticks =
            (payload['ticks'] as num?)?.toInt() ?? 0;
        widget.onDialRotate?.call(ticks);
        _requestFrame();
      case 'dialDown':
        widget.onDialDown?.call();
        _requestFrame();
      case 'dialUp':
        widget.onDialUp?.call();
        _requestFrame();
      case 'touchTap':
        final tapPos = payload['tapPos'] as List<dynamic>?;
        final pos = tapPos != null && tapPos.length >= 2
            ? Offset(
                (tapPos[0] as num).toDouble(),
                (tapPos[1] as num).toDouble(),
              )
            : Offset(
                StreamDeckLayout.touchSlotWidth / 2,
                StreamDeckLayout.touchHeight / 2,
              );
        widget.onTouchTap?.call(pos);
        _requestFrame();
      case 'willAppear':
      case 'didReceiveSettings':
        final settings =
            payload['settings'] as Map<String, dynamic>? ?? {};
        widget.onSettings?.call(settings);
    }
  }

  void _requestFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      StreamDeckScope.of(context).captureService.requestFrame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.col * StreamDeckLayout.touchSlotWidth,
      top: StreamDeckLayout.touchTop,
      width: StreamDeckLayout.touchSlotWidth,
      height: StreamDeckLayout.touchHeight,
      child: widget.child,
    );
  }
}

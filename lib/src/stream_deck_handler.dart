import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/src/frame_capture_service.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:flutter_remote_display/src/stream_deck_layout.dart';

/// Provides [StreamDeckClient] and [FrameCaptureService] to the widget
/// tree. [StreamDeckKey] and [StreamDeckDial] use this to subscribe to
/// events and trigger frame captures.
class StreamDeckScope extends InheritedWidget {
  const StreamDeckScope({super.key, required this.client, required this.captureService, required super.child});

  final StreamDeckClient client;
  final FrameCaptureService captureService;

  static StreamDeckScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StreamDeckScope>();
    assert(scope != null, 'No StreamDeckScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(StreamDeckScope oldWidget) =>
      client != oldWidget.client || captureService != oldWidget.captureService;
}

/// Shared lifecycle logic for [StreamDeckKey] and [StreamDeckDial].
///
/// Manages tile registration/unregistration with
/// [FrameCaptureService], event subscription via
/// [StreamDeckClient.contextEvents], and continuous capture toggling.
mixin _TileRegistrationMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey boundaryKey = GlobalKey();
  StreamSubscription<Map<String, dynamic>>? _sub;
  String? _contextId;
  StreamDeckScope? _scope;

  /// The context ID for this tile (from the widget).
  String get tileContextId;

  /// Whether continuous capture is enabled (from the widget).
  bool get tileContinuous;

  /// Called for each event received on this tile's context stream.
  void onTileEvent(Map<String, dynamic> msg);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scope = StreamDeckScope.of(context);
    _updateRegistration();
  }

  @override
  void dispose() {
    _unregister();
    _sub?.cancel();
    super.dispose();
  }

  void didUpdateTileContinuous(bool oldContinuous) {
    if (oldContinuous == tileContinuous) return;
    final id = _contextId;
    if (id == null) return;
    final capture = _scope?.captureService;
    if (capture == null) return;
    if (tileContinuous) {
      capture.startContinuousCapture(id);
    } else {
      capture.stopContinuousCapture(id);
    }
  }

  void _updateRegistration() {
    final scope = _scope;
    if (scope == null) {
      return;
    }
    final newId = tileContextId;
    if (newId == _contextId) {
      return;
    }
    _unregister();
    _contextId = newId;
    _sub = scope.client.contextEvents(newId).listen(onTileEvent);
    scope.captureService.registerTile(newId, boundaryKey);
    if (tileContinuous) {
      scope.captureService.startContinuousCapture(newId);
    }
  }

  void _unregister() {
    _sub?.cancel();
    _sub = null;
    if (_contextId != null) {
      _scope?.captureService.unregisterTile(_contextId!);
      _contextId = null;
    }
  }

  void markDirty() {
    final id = _contextId;
    if (id == null) return;
    final capture = _scope?.captureService;
    if (capture == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      capture.markAllDirty();
    });
  }
}

/// A single key on the Stream Deck grid.
///
/// Positions itself inside a [Stack] based on (col, row). Wraps child
/// in a [RepaintBoundary] for per-tile capture. Synthesises pointer
/// events so the [child] can use standard [GestureDetector] callbacks.
class StreamDeckKey extends StatefulWidget {
  const StreamDeckKey({
    super.key,
    required this.contextId,
    required this.col,
    required this.row,
    this.continuous = false,
    this.onSettings,
    required this.child,
  });

  final String contextId;
  final int col;
  final int row;
  final bool continuous;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final Widget child;

  @override
  State<StreamDeckKey> createState() => _StreamDeckKeyState();
}

class _StreamDeckKeyState extends State<StreamDeckKey> with _TileRegistrationMixin {
  static int _nextPointer = 1;
  int? _activePointer;

  @override
  String get tileContextId => widget.contextId;

  @override
  bool get tileContinuous => widget.continuous;

  @override
  void didUpdateWidget(StreamDeckKey oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateTileContinuous(oldWidget.continuous);
  }

  @override
  void onTileEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>? ?? {};
    switch (event) {
      case 'willAppear':
        _updateRegistration();
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        widget.onSettings?.call(settings);
      case 'keyDown':
        _injectPointerDown();
      case 'keyUp':
        _injectPointerUp();
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        widget.onSettings?.call(settings);
      case 'willDisappear':
        _unregister();
    }
  }

  void _injectPointerDown() {
    // Cancel leaked pointer if keyDown arrives without keyUp.
    if (_activePointer != null) {
      _injectPointerUp();
    }
    final pointer = _nextPointer++;
    _activePointer = pointer;
    final center = _keyCenter();
    final event = PointerDownEvent(pointer: pointer, position: center, kind: PointerDeviceKind.touch);
    GestureBinding.instance.handlePointerEvent(event);
    markDirty();
  }

  void _injectPointerUp() {
    final pointer = _activePointer;
    if (pointer == null) {
      return;
    }
    _activePointer = null;
    final center = _keyCenter();
    final event = PointerUpEvent(pointer: pointer, position: center, kind: PointerDeviceKind.touch);
    GestureBinding.instance.handlePointerEvent(event);
    markDirty();
  }

  Offset _keyCenter() {
    final origin = StreamDeckLayout.keyOrigin(widget.col, widget.row);
    return origin + const Offset(StreamDeckLayout.keySize / 2, StreamDeckLayout.keySize / 2);
  }

  @override
  Widget build(BuildContext context) {
    final origin = StreamDeckLayout.keyOrigin(widget.col, widget.row);
    return Positioned(
      left: origin.dx,
      top: origin.dy,
      width: StreamDeckLayout.keySize,
      height: StreamDeckLayout.keySize,
      child: RepaintBoundary(key: boundaryKey, child: widget.child),
    );
  }
}

/// A single encoder/dial slot on the Stream Deck touchscreen strip.
///
/// Positions itself inside a [Stack] based on column index. Wraps child
/// in a [RepaintBoundary] for per-tile capture. Subscribes to events
/// and calls the matching callback.
class StreamDeckDial extends StatefulWidget {
  const StreamDeckDial({
    super.key,
    required this.contextId,
    required this.col,
    this.continuous = false,
    this.onDialRotate,
    this.onDialDown,
    this.onDialUp,
    this.onTouchTap,
    this.onSettings,
    required this.child,
  });

  final String contextId;
  final int col;
  final bool continuous;
  final ValueChanged<int>? onDialRotate;
  final VoidCallback? onDialDown;
  final VoidCallback? onDialUp;
  final ValueChanged<Offset>? onTouchTap;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final Widget child;

  @override
  State<StreamDeckDial> createState() => _StreamDeckDialState();
}

class _StreamDeckDialState extends State<StreamDeckDial> with _TileRegistrationMixin {
  @override
  String get tileContextId => widget.contextId;

  @override
  bool get tileContinuous => widget.continuous;

  @override
  void didUpdateWidget(StreamDeckDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateTileContinuous(oldWidget.continuous);
  }

  @override
  void onTileEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>? ?? {};

    switch (event) {
      case 'willAppear':
        _updateRegistration();
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        widget.onSettings?.call(settings);
      case 'dialRotate':
        final ticks = (payload['ticks'] as num?)?.toInt() ?? 0;
        widget.onDialRotate?.call(ticks);
        markDirty();
      case 'dialDown':
        widget.onDialDown?.call();
        markDirty();
      case 'dialUp':
        widget.onDialUp?.call();
        markDirty();
      case 'touchTap':
        final tapPos = payload['tapPos'] as List<dynamic>?;
        final pos = tapPos != null && tapPos.length >= 2
            ? Offset((tapPos[0] as num).toDouble(), (tapPos[1] as num).toDouble())
            : Offset(StreamDeckLayout.touchSlotWidth / 2, StreamDeckLayout.touchHeight / 2);
        widget.onTouchTap?.call(pos);
        markDirty();
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        widget.onSettings?.call(settings);
      case 'willDisappear':
        _unregister();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.col * StreamDeckLayout.touchSlotWidth,
      top: StreamDeckLayout.touchTop,
      width: StreamDeckLayout.touchSlotWidth,
      height: StreamDeckLayout.touchHeight,
      child: RepaintBoundary(key: boundaryKey, child: widget.child),
    );
  }
}

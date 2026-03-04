import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/src/frame_capture_service.dart';
import 'package:flutter_remote_display/src/stream_deck_client.dart';
import 'package:flutter_remote_display/src/stream_deck_event.dart';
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

/// Controller for a single Stream Deck tile (key or dial).
///
/// Created internally by [StreamDeckKey] and [StreamDeckDial] and
/// delivered via their `onCreated` callback. Exposes a typed event
/// stream and a settings listenable.
class StreamDeckTileController {
  final _eventController = StreamController<StreamDeckEvent>.broadcast();
  final _settings = ValueNotifier<Map<String, dynamic>>({});
  bool _disposed = false;

  /// Typed event stream for this tile.
  Stream<StreamDeckEvent> get events => _eventController.stream;

  /// Current settings for this tile, updated on `willAppear` and
  /// `didReceiveSettings`.
  ValueListenable<Map<String, dynamic>> get settings => _settings;

  /// Adds an event to the stream. No-op after [dispose].
  void addEvent(StreamDeckEvent event) {
    if (_disposed) return;
    _eventController.add(event);
  }

  /// Updates the settings notifier. No-op after [dispose].
  void updateSettings(Map<String, dynamic> settings) {
    if (_disposed) return;
    _settings.value = settings;
  }

  /// Closes the event stream and disposes the settings notifier.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _eventController.close();
    _settings.dispose();
  }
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
  StreamDeckTileController? _tileController;
  bool _controllerDelivered = false;

  /// The context ID for this tile (from the widget).
  String get tileContextId;

  /// Whether continuous capture is enabled (from the widget).
  bool get tileContinuous;

  /// Called for each event received on this tile's context stream.
  void onTileEvent(Map<String, dynamic> msg);

  /// The `onCreated` callback from the widget.
  ValueChanged<StreamDeckTileController>? get onTileCreated;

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
    _tileController?.dispose();
    _tileController = null;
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

  /// Returns the tile controller, creating it on first access and
  /// delivering it via [onTileCreated] once.
  StreamDeckTileController _ensureController() {
    var controller = _tileController;
    if (controller == null) {
      controller = StreamDeckTileController();
      _tileController = controller;
    }
    if (!_controllerDelivered) {
      _controllerDelivered = true;
      onTileCreated?.call(controller);
    }
    return controller;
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
    this.onCreated,
    required this.child,
  });

  final String contextId;
  final int col;
  final int row;
  final bool continuous;
  final ValueChanged<StreamDeckTileController>? onCreated;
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
  ValueChanged<StreamDeckTileController>? get onTileCreated => widget.onCreated;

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
        _ensureController().updateSettings(settings);
      case 'keyDown':
        _injectPointerDown();
        _ensureController().addEvent(const KeyDownEvent());
      case 'keyUp':
        _injectPointerUp();
        _ensureController().addEvent(const KeyUpEvent());
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        _ensureController().updateSettings(settings);
      case 'willDisappear':
        _unregister();
    }
  }

  void _injectPointerDown() {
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
/// in a [RepaintBoundary] for per-tile capture. Events are emitted on
/// the [StreamDeckTileController] delivered via [onCreated].
class StreamDeckDial extends StatefulWidget {
  const StreamDeckDial({
    super.key,
    required this.contextId,
    required this.col,
    this.continuous = false,
    this.onCreated,
    required this.child,
  });

  final String contextId;
  final int col;
  final bool continuous;
  final ValueChanged<StreamDeckTileController>? onCreated;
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
  ValueChanged<StreamDeckTileController>? get onTileCreated => widget.onCreated;

  @override
  void didUpdateWidget(StreamDeckDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateTileContinuous(oldWidget.continuous);
  }

  @override
  void onTileEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>? ?? {};
    final controller = _ensureController();

    switch (event) {
      case 'willAppear':
        _updateRegistration();
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        controller.updateSettings(settings);
      case 'dialRotate':
        final ticks = (payload['ticks'] as num?)?.toInt() ?? 0;
        controller.addEvent(DialRotateEvent(ticks));
        markDirty();
      case 'dialDown':
        controller.addEvent(const DialDownEvent());
        markDirty();
      case 'dialUp':
        controller.addEvent(const DialUpEvent());
        markDirty();
      case 'touchTap':
        final tapPos = payload['tapPos'] as List<dynamic>?;
        final pos = tapPos != null && tapPos.length >= 2
            ? Offset((tapPos[0] as num).toDouble(), (tapPos[1] as num).toDouble())
            : Offset(StreamDeckLayout.touchSlotWidth / 2, StreamDeckLayout.touchHeight / 2);
        controller.addEvent(TouchTapEvent(pos));
        markDirty();
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        controller.updateSettings(settings);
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

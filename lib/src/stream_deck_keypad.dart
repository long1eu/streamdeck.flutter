import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/action_registration_mixin.dart';
import 'package:streamdeck_flutter/src/stream_deck_action_controller.dart';
import 'package:streamdeck_flutter/src/stream_deck_event.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart' hide KeyDownEvent, KeyUpEvent;

class StreamDeckKeypad extends StatefulWidget {
  const StreamDeckKeypad({
    super.key,
    required this.context,
    required this.column,
    required this.row,
    this.continuous = false,
    this.onCreated,
    required this.child,
  });

  final String context;
  final int column;
  final int row;
  final bool continuous;
  final ValueChanged<StreamDeckActionController>? onCreated;
  final Widget child;

  @override
  State<StreamDeckKeypad> createState() => _StreamDeckKeypadState();
}

class _StreamDeckKeypadState extends State<StreamDeckKeypad> with ActionRegistrationMixin {
  static int _nextPointer = 1;
  int? _activePointer;

  @override
  String get tileContextId => widget.context;

  @override
  bool get tileContinuous => widget.continuous;

  @override
  ValueChanged<StreamDeckActionController>? get onTileCreated => widget.onCreated;

  @override
  void didUpdateWidget(StreamDeckKeypad oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateTileContinuous(oldWidget.continuous);
  }

  @override
  void onTileEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>? ?? {};
    switch (event) {
      case 'willAppear':
        updateRegistration();
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        ensureController().updateSettings(settings);
      case 'keyDown':
        _injectPointerDown();
        ensureController().addEvent(const sd.KeyDownEvent());
      case 'keyUp':
        _injectPointerUp();
        ensureController().addEvent(const sd.KeyUpEvent());
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        ensureController().updateSettings(settings);
      case 'sendToPlugin':
        ensureController().addEvent(sd.SendToPluginEvent(payload));
      case 'willDisappear':
        unregister();
    }
  }

  void _injectPointerDown() {
    if (_activePointer != null) {
      _injectPointerUp();
    }
    final pointer = _nextPointer++;
    _activePointer = pointer;
    final center = layout.keyCenter(widget.column, widget.row);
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
    final center = layout.keyCenter(widget.column, widget.row);
    final event = PointerUpEvent(pointer: pointer, position: center, kind: PointerDeviceKind.touch);
    GestureBinding.instance.handlePointerEvent(event);
    markDirty();
  }

  @override
  Widget build(BuildContext context) {
    final l = layout;
    final origin = l.keyOrigin(widget.column, widget.row);
    return Positioned(
      left: origin.dx,
      top: origin.dy,
      width: l.keySize,
      height: l.keySize,
      child: RepaintBoundary(key: boundaryKey, child: widget.child),
    );
  }
}

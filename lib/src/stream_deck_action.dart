part of '../streamdeck_flutter.dart';

/// Unified widget that auto-selects [StreamDeckKeypad] or [StreamDeckEncoder]
/// based on [ActionContext.payload.type].
///
/// Handles `ValueKey` internally and defaults [animating] to `true`.
/// Provides direct event callbacks instead of requiring imperative
/// `onCreated` + `controller.events.listen` wiring.
class StreamDeckAction extends StatefulWidget {
  const StreamDeckAction({
    super.key,
    required this.action,
    this.animating = true,
    this.onCreated,
    this.onKeyDown,
    this.onKeyUp,
    this.onDialRotate,
    this.onDialDown,
    this.onDialUp,
    this.onTouchTap,
    this.onSettings,
    this.onSendToPlugin,
    this.keypadChild,
    this.encoderChild,
  }) : assert(
          keypadChild != null || encoderChild != null,
          'At least one of keypadChild or encoderChild must be provided',
        );

  final ActionContext action;
  final bool animating;
  final ValueChanged<StreamDeckActionController>? onCreated;
  final VoidCallback? onKeyDown;
  final VoidCallback? onKeyUp;
  final void Function(int ticks)? onDialRotate;
  final VoidCallback? onDialDown;
  final VoidCallback? onDialUp;
  final void Function(Offset position)? onTouchTap;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final ValueChanged<Map<String, dynamic>>? onSendToPlugin;

  /// Child widget rendered for keypad actions. Falls back to
  /// [encoderChild] if not provided.
  final Widget? keypadChild;

  /// Child widget rendered for encoder actions. Falls back to
  /// [keypadChild] if not provided.
  final Widget? encoderChild;

  @override
  State<StreamDeckAction> createState() => _StreamDeckActionState();
}

class _StreamDeckActionState extends State<StreamDeckAction> {
  StreamSubscription<StreamDeckEvent>? _eventSub;
  StreamSubscription<Map<String, dynamic>>? _settingsSub;

  void _onCreated(StreamDeckActionController controller) {
    _eventSub?.cancel();
    _settingsSub?.cancel();

    _eventSub = controller.events.listen((event) {
      switch (event) {
        case sd.KeyDownEvent():
          widget.onKeyDown?.call();
        case sd.KeyUpEvent():
          widget.onKeyUp?.call();
        case sd.DialRotateEvent(:final ticks):
          widget.onDialRotate?.call(ticks);
        case sd.DialDownEvent():
          widget.onDialDown?.call();
        case sd.DialUpEvent():
          widget.onDialUp?.call();
        case sd.TouchTapEvent(:final position):
          widget.onTouchTap?.call(position);
        case sd.SendToPluginEvent(:final payload):
          widget.onSendToPlugin?.call(payload);
        case sd.WillAppearEvent():
        case sd.WillDisappearEvent():
          break;
      }
    });

    if (widget.onSettings != null) {
      _settingsSub = controller.settings.skip(1).listen(
        widget.onSettings,
      );
    }

    widget.onCreated?.call(controller);
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    _settingsSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;
    final isEncoder = action.payload.type == ActionType.encoder;

    if (isEncoder) {
      return StreamDeckEncoder(
        key: ValueKey(action.context),
        action: action,
        animating: widget.animating,
        onCreated: _onCreated,
        child: widget.encoderChild ?? widget.keypadChild!,
      );
    }

    return StreamDeckKeypad(
      key: ValueKey(action.context),
      action: action,
      animating: widget.animating,
      onCreated: _onCreated,
      child: widget.keypadChild ?? widget.encoderChild!,
    );
  }
}

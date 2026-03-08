part of '../streamdeck_flutter.dart';

class StreamDeckAction extends StatefulWidget {
  const StreamDeckAction({
    super.key,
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

  final Widget? keypadChild;
  final Widget? encoderChild;

  @override
  State<StreamDeckAction> createState() => _StreamDeckActionState();
}

class _StreamDeckActionState extends State<StreamDeckAction> {
  StreamSubscription<sd.CommonReceivedEvent>? _eventSub;

  void _onControllerCreated(StreamDeckActionController controller) {
    widget.onCreated?.call(controller);
    _eventSub?.cancel();
    _eventSub = controller.events.listen(_handleEvent);
  }

  void _handleEvent(sd.CommonReceivedEvent event) {
    switch (event) {
      case sd.KeyDownEvent():
        widget.onKeyDown?.call();
      case sd.KeyUpEvent():
        widget.onKeyUp?.call();
      case sd.DialRotateEvent():
        widget.onDialRotate?.call(event.payload.ticks);
      case sd.DialPressEvent():
        if (event.payload.pressed) {
          widget.onDialDown?.call();
        } else {
          widget.onDialUp?.call();
        }
      case sd.TouchTapEvent():
        widget.onTouchTap?.call(
          Offset(event.payload.tapPos[0].toDouble(), event.payload.tapPos[1].toDouble()),
        );
      case sd.WillAppearEvent():
        widget.onSettings?.call(event.payload.settings);
      case sd.DidReceiveSettingsEvent():
        widget.onSettings?.call(event.payload.settings);
      default:
        break;
    }
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = StreamDesk.actionOf(context)!;

    if (action.type == ActionType.encoder) {
      return StreamDeckEncoder(
        key: ValueKey(action.context),
        animating: widget.animating,
        child: widget.encoderChild ?? widget.keypadChild!,
        onCreate: _onControllerCreated,
      );
    }

    return StreamDeckKeypad(
      key: ValueKey(action.context),
      animating: widget.animating,
      child: widget.keypadChild ?? widget.encoderChild!,
      onCreate: _onControllerCreated,
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/dial.dart';
import 'package:streamdeck_flutter/src/keypad.dart';

class StreamDeckAction extends StatefulWidget {
  const StreamDeckAction({
    super.key,
    this.animating = true,
    this.onKeyDown,
    this.onKeyUp,
    this.onDialRotate,
    this.onDialDown,
    this.onDialUp,
    this.onTouchTap,
    this.onSettings,
    this.keypadChild,
    this.encoderChild,
  }) : assert(
         keypadChild != null || encoderChild != null,
         'At least one of keypadChild or encoderChild must be provided',
       );

  final bool animating;
  final VoidCallback? onKeyDown;
  final VoidCallback? onKeyUp;
  final void Function(int ticks)? onDialRotate;
  final VoidCallback? onDialDown;
  final VoidCallback? onDialUp;
  final void Function(Offset position)? onTouchTap;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final Widget? keypadChild;
  final Widget? encoderChild;

  @override
  State<StreamDeckAction> createState() => _StreamDeckActionState();
}

class _StreamDeckActionState extends State<StreamDeckAction> with StreamDeckMixin {
  StreamSubscription<CommonReceivedEvent>? _eventSub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (action == null) return;
    _eventSub?.cancel();
    _eventSub = client.eventsFor(action!.context).listen(_handleEvent);
  }

  void _handleEvent(CommonReceivedEvent event) {
    switch (event) {
      case KeyDownEvent():
        widget.onKeyDown?.call();
      case KeyUpEvent():
        widget.onKeyUp?.call();
      case DialRotateEvent():
        widget.onDialRotate?.call(event.payload.ticks);
      case DialPressEvent():
        if (event.payload.pressed) {
          widget.onDialDown?.call();
        } else {
          widget.onDialUp?.call();
        }
      case TouchTapEvent():
        widget.onTouchTap?.call(Offset(event.payload.tapPos[0].toDouble(), event.payload.tapPos[1].toDouble()));
      case ActionInfo():
        widget.onSettings?.call(event.payload.settings);
      case DidReceiveSettingsEvent():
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
    final action = StreamDeck.actionOf(context)!;

    if (action.payload.controller == ActionType.encoder) {
      return Dial(
        key: ValueKey(action.context),
        animating: widget.animating,
        child: widget.encoderChild ?? widget.keypadChild!,
      );
    }

    return Keypad(
      key: ValueKey(action.context),
      animating: widget.animating,
      child: widget.keypadChild ?? widget.encoderChild!,
    );
  }
}

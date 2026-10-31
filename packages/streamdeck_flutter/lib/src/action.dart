import 'dart:async';

import 'package:flutter/material.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/dial.dart';
import 'package:streamdeck_flutter/src/keypad.dart';

class StreamDeckAction extends StatefulWidget {
  const StreamDeckAction({
    super.key,
    this.animating = false,
    this.onKeyDown,
    this.onKeyUp,
    this.onDialRotate,
    this.onDialDown,
    this.onDialUp,
    this.onTouchTap,
    this.onSettings,
    required this.builder,
  });

  /// Captures this tile on every frame instead of only after it repaints.
  ///
  /// Leave this off unless pixels change without the tile repainting: a
  /// [FadeTransition], an [Opacity] or a nested [RepaintBoundary] updates its
  /// own layer, so the tile is never marked dirty.
  final bool animating;
  final VoidCallback? onKeyDown;
  final VoidCallback? onKeyUp;
  final ValueChanged<int>? onDialRotate;
  final VoidCallback? onDialDown;
  final VoidCallback? onDialUp;
  final ValueChanged<Offset>? onTouchTap;
  final ValueChanged<Map<String, dynamic>>? onSettings;
  final WidgetBuilder builder;

  @override
  State<StreamDeckAction> createState() => _StreamDeckActionState();
}

class _StreamDeckActionState extends State<StreamDeckAction> with StreamDeckMixin {
  StreamSubscription<ActionEvent>? _eventSub;
  String? _lastContext;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (action == null) return;
    final ctx = action!.context;
    if (_lastContext != ctx) {
      _lastContext = ctx;
      _eventSub?.cancel();
      _eventSub = client.events.listen(_handleEvent);
    }
  }

  void _handleEvent(ActionEvent event) {
    switch (event) {
      case KeyDownEvent():
        widget.onKeyDown?.call();
      case KeyUpEvent():
        widget.onKeyUp?.call();
      case DialRotateEvent():
        widget.onDialRotate?.call(event.payload.ticks);
      case DialDownEvent():
        widget.onDialDown?.call();
      case DialUpEvent():
        widget.onDialUp?.call();
      case TouchTapEvent():
        widget.onTouchTap?.call(Offset(event.payload.tapPos[0].toDouble(), event.payload.tapPos[1].toDouble()));
      case WillAppearEvent():
        widget.onSettings?.call(event.payload.settings);
      case DidReceiveSettingsEvent():
        widget.onSettings?.call(event.payload.settings);
      case WillDisappearEvent():
      case TitleParametersDidChangeEvent():
      case PropertyInspectorDidAppearEvent():
      case PropertyInspectorDidDisappearEvent():
      case DidReceiveResourcesEvent():
      case SendToPluginEvent():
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
    if (action.payload.controller == Controller.encoder) {
      return Dial(
        key: ValueKey(action.context), //
        animating: widget.animating,
        builder: widget.builder,
      );
    } else {
      return Keypad(
        key: ValueKey(action.context), //
        animating: widget.animating,
        builder: widget.builder,
      );
    }
  }
}

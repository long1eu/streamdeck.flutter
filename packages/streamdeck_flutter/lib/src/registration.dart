import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/raster.dart';

@protected
mixin StreamDeckActionRegistrationMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey boundaryKey = GlobalKey();
  StreamSubscription<CommonReceivedEvent>? _sub;
  ActionInfo? _action;
  final bool _animating = true;
  Raster? _raster;
  int _pointerIdCounter = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    updateRegistration();
  }

  void updateRegistration() {
    final action = StreamDeck.actionOf(context)!;
    if (_sub != null && action.context == _action?.context) return;

    unregister();
    _action = action;

    final client = StreamDeck.clientOf(context);
    _sub = client.eventsFor(action.context).listen(onActionEvent);

    _raster = StreamDeck.rasterOf(context);
    _raster!.registerAction(action, boundaryKey);
    if (_animating) {
      _raster!.startAnimating(action.context);
    }
  }

  void didUpdateActionAnimating(bool oldAnimating) {
    if (oldAnimating == _animating) return;

    if (_action == null || _raster == null) return;

    if (_animating) {
      _raster!.startAnimating(_action!.context);
    } else {
      _raster!.stopAnimating(_action!.context);
    }
  }

  void onActionEvent(CommonReceivedEvent event) {
    switch (event) {
      case ActionInfo():
        updateRegistration();
      case DidReceiveSettingsEvent():
        break;
      case WillDisappearEvent():
        unregister();
      case KeyDownEvent():
        _injectTap();
        markDirty();
      case TouchTapEvent():
        _injectTap(localX: event.payload.tapPos[0].toDouble(), localY: event.payload.tapPos[1].toDouble());
        markDirty();
      case DialRotateEvent():
        _injectScroll(event.payload.ticks);
        markDirty();
      case DialPressEvent():
        _injectTap();
        markDirty();
    }
  }

  void _injectTap({double? localX, double? localY}) {
    final renderObject = boundaryKey.currentContext?.findRenderObject();
    if (renderObject is! RenderBox) return;

    final size = renderObject.size;
    final localPosition = Offset(localX ?? size.width / 2, localY ?? size.height / 2);
    final globalPosition = renderObject.localToGlobal(localPosition);
    final pointerId = ++_pointerIdCounter;

    GestureBinding.instance.handlePointerEvent(PointerDownEvent(pointer: pointerId, position: globalPosition));
    GestureBinding.instance.handlePointerEvent(PointerUpEvent(pointer: pointerId, position: globalPosition));
  }

  void markDirty() {
    if (_raster == null || _action == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_action != null) {
        _raster?.markDirty(_action!.context);
      }
    });
  }

  void unregister() {
    _sub?.cancel();
    _sub = null;
    if (_action != null) {
      _raster?.unregisterAction(_action!.context);
      _action = null;
    }
  }

  void _injectScroll(int ticks) {
    final renderObject = boundaryKey.currentContext?.findRenderObject();
    if (renderObject is! RenderBox) return;

    final center = renderObject.size.center(Offset.zero);
    final globalPosition = renderObject.localToGlobal(center);

    GestureBinding.instance.handlePointerEvent(PointerAddedEvent(position: globalPosition));
    GestureBinding.instance.handlePointerEvent(
      PointerScrollEvent(position: globalPosition, scrollDelta: Offset(0, ticks * 20.0)),
    );
  }

  @override
  void dispose() {
    _sub?.cancel();
    _sub = null;
    if (_action != null) {
      _raster?.unregisterAction(_action!.context);
    }
    _action = null;
    _raster = null;
    super.dispose();
  }
}

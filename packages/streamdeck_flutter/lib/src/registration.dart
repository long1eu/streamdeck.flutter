import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/context.dart';
import 'package:streamdeck_flutter/src/raster.dart';

class ActionRegistrationWidget extends StatefulWidget {
  const ActionRegistrationWidget({
    super.key, //
    required this.builder,
    required this.animating,
    required this.boundaryKey,
  });

  final bool animating;
  final WidgetBuilder builder;
  final GlobalKey boundaryKey;

  @override
  State<ActionRegistrationWidget> createState() => _ActionRegistrationWidgetState();
}

class _ActionRegistrationWidgetState extends State<ActionRegistrationWidget> {
  StreamSubscription<ActionEvent>? _sub;
  ActionInfo? _action;
  Raster? _raster;
  int _pointerIdCounter = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    updateRegistration();
  }

  @override
  void didUpdateWidget(ActionRegistrationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    didUpdateActionAnimating(oldWidget.animating);
  }

  bool _registered = false;

  void updateRegistration() {
    final action = StreamDeck.actionOf(context)!;
    if (action.action.isEmpty) return;

    // Slot reassigned to a different context: drop the old subscription first.
    if (_action != null && action.context != _action!.context) {
      _teardown();
    }

    _action = action;
    _sub ??= StreamDeck.of(context).client.eventsFor(action.context).listen(onActionEvent);

    if (!_registered) {
      _raster = StreamDeck.rasterOf(context);
      _raster!.registerAction(action, widget.boundaryKey);
      _registered = true;
      markDirty();
      if (widget.animating) {
        _raster!.startAnimating(action.context);
      }
    }
  }

  void didUpdateActionAnimating(bool oldAnimating) {
    if (oldAnimating == widget.animating) return;

    if (_action == null || _raster == null) return;

    if (widget.animating) {
      _raster!.startAnimating(_action!.context);
    } else {
      _raster!.stopAnimating(_action!.context);
    }
  }

  void onActionEvent(ActionEvent event) {
    switch (event) {
      case WillAppearEvent():
        updateRegistration();
      case WillDisappearEvent():
        // SD frequently fires willDisappear immediately followed by willAppear
        // for the same context (paste/select). Drop the raster registration but
        // KEEP listening, so the trailing willAppear re-registers us. Otherwise
        // the tile is never captured again — visible as a black dial strip
        // (or a key stuck on its default icon) until a page reload.
        if (_action != null) _raster?.unregisterAction(_action!.context);
        _registered = false;
      case KeyDownEvent():
      case DialDownEvent():
        _injectTap();
      case TouchTapEvent():
        _injectTap(localX: event.payload.tapPos[0].toDouble(), localY: event.payload.tapPos[1].toDouble());
      case DialRotateEvent():
        _injectScroll(event.payload.ticks);
      case DidReceiveSettingsEvent():
      case KeyUpEvent():
      case DialUpEvent():
      case TitleParametersDidChangeEvent():
      case PropertyInspectorDidAppearEvent():
      case PropertyInspectorDidDisappearEvent():
      case DidReceiveResourcesEvent():
      case SendToPluginEvent():
        break;
    }
  }

  void _injectTap({double? localX, double? localY}) {
    final renderObject = widget.boundaryKey.currentContext?.findRenderObject();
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

  void _teardown() {
    _sub?.cancel();
    _sub = null;
    if (_registered && _action != null) {
      _raster?.unregisterAction(_action!.context);
    }
    _action = null;
    _registered = false;
  }

  void _injectScroll(int ticks) {
    final renderObject = widget.boundaryKey.currentContext?.findRenderObject();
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
    _teardown();
    _raster = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context);
  }
}

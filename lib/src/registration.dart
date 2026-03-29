part of '../streamdeck_flutter.dart';

mixin _StreamDeckActionRegistrationMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey boundaryKey = GlobalKey();
  StreamSubscription<sd.CommonReceivedEvent>? _sub;
  ActionInfo? _action;
  bool _animating = true;
  Raster? _raster;
  int _pointerIdCounter = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    updateRegistration();
  }

  void updateRegistration() {
    final action = StreamDeck.actionOf(context)!;
    if (_sub != null && action == _action) return;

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

  void onActionEvent(sd.CommonReceivedEvent event) {
    switch (event) {
      case sd.WillAppearEvent():
        updateRegistration();
      case sd.DidReceiveSettingsEvent():
        break;
      case sd.WillDisappearEvent():
        unregister();
      case sd.KeyDownEvent():
        _injectTap();
        markDirty();
      case sd.TouchTapEvent():
        _injectTap(localX: event.payload.tapPos[0].toDouble(), localY: event.payload.tapPos[1].toDouble());
        markDirty();
      case sd.DialRotateEvent():
        _injectScroll(event.payload.ticks);
        markDirty();
      case sd.DialPressEvent():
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

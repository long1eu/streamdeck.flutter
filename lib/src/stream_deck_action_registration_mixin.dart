part of '../streamdeck_flutter.dart';

class StreamDeckActionController extends ChangeNotifier {
  StreamDeckActionController({bool animating = true, required ActionInfo info, required StreamDeckClient client})
    : _animating = animating,
      _client = client,
      _info = info;

  bool _animating;

  bool get animating => _animating;

  set animating(bool value) {
    _animating = value;
    notifyListeners();
  }

  ActionInfo? _info;

  ActionInfo? get info => _info;

  set info(ActionInfo? value) {
    _info = value;
    notifyListeners();
  }

  late StreamDeckClient _client;

  Stream<sd.CommonReceivedEvent>? _events;

  Stream<sd.CommonReceivedEvent> get events => _events ??= _client.events
      .whereType<sd.CommonReceivedEvent>()
      .where((event) => event.context == _info?.context)
      .publish()
      .refCount();

  void setSettings(Map<String, dynamic> settings) {
    final ctx = _info?.context;
    if (ctx == null) return;
    _client.setSettings(context: ctx, settings: settings);
  }

  void showAlert() {
    final ctx = _info?.context;
    if (ctx == null) return;
    _client.showAlert(context: ctx);
  }

  @override
  void dispose() {
    _events = null;
    _info = null;
    super.dispose();
  }
}

typedef _OnCreate = void Function(StreamDeckActionController controller);

mixin _StreamDeckActionRegistrationMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey boundaryKey = GlobalKey();
  StreamSubscription<sd.CommonReceivedEvent>? _sub;
  StreamDeckActionController? _controller;
  RasterService? _cachedRaster;

  _OnCreate? get _onCreate => null;

  int _pointerIdCounter = 0;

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
        _injectTap(
          localX: event.payload.tapPos[0].toDouble(),
          localY: event.payload.tapPos[1].toDouble(),
        );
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
    final localPosition = Offset(
      localX ?? size.width / 2,
      localY ?? size.height / 2,
    );
    final globalPosition = renderObject.localToGlobal(localPosition);
    final pointerId = ++_pointerIdCounter;

    GestureBinding.instance.handlePointerEvent(
      PointerDownEvent(pointer: pointerId, position: globalPosition),
    );
    GestureBinding.instance.handlePointerEvent(
      PointerUpEvent(pointer: pointerId, position: globalPosition),
    );
  }

  void _injectScroll(int ticks) {
    final renderObject = boundaryKey.currentContext?.findRenderObject();
    if (renderObject is! RenderBox) return;

    final center = renderObject.size.center(Offset.zero);
    final globalPosition = renderObject.localToGlobal(center);

    GestureBinding.instance.handlePointerEvent(
      PointerAddedEvent(position: globalPosition),
    );
    GestureBinding.instance.handlePointerEvent(
      PointerScrollEvent(
        position: globalPosition,
        scrollDelta: Offset(0, ticks * 20.0),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    updateRegistration();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _sub = null;
    final info = _controller?.info;
    if (info != null) {
      _cachedRaster?.unregisterAction(info.context);
    }
    _controller?.dispose();
    _controller = null;
    _cachedRaster = null;
    super.dispose();
  }

  StreamDeckActionController get controller {
    if (_controller != null) {
      return _controller!;
    }

    final info = StreamDesk.actionOf(context)!;
    final client = StreamDesk.clientOf(context)!;

    _controller = StreamDeckActionController(info: info, client: client);
    _onCreate?.call(_controller!);
    return _controller!;
  }

  void didUpdateActionAnimating(bool oldAnimating) {
    if (oldAnimating == controller.animating) {
      return;
    }

    final info = controller.info;
    if (info == null) {
      return;
    }

    if (_cachedRaster == null) {
      return;
    }
    if (controller.animating) {
      _cachedRaster!.startAnimating(info.context);
    } else {
      _cachedRaster!.stopAnimating(info.context);
    }
  }

  void updateRegistration() {
    final action = StreamDesk.actionOf(context)!;
    if (_sub != null && action == controller.info) {
      return;
    }
    unregister();
    controller.info = action;

    _sub = controller.events.listen(onActionEvent);

    _cachedRaster = StreamDesk.rasterOf(context)!;
    _cachedRaster!.registerAction(action, boundaryKey);
    if (controller.animating) {
      _cachedRaster!.startAnimating(action.context);
    }
  }

  void unregister() {
    _sub?.cancel();
    _sub = null;
    final info = _controller?.info;
    if (info != null) {
      _cachedRaster?.unregisterAction(info.context);
      _controller?.info = null;
    }
  }

  void markDirty() {
    if (_cachedRaster == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cachedRaster?.markDirty(controller.info!.context);
    });
  }
}

part of '../streamdeck_flutter.dart';

abstract class ActionWidget extends StatefulWidget {
  ActionContext get action;
}

mixin _StreamDeckActionRegistrationMixin<T extends ActionWidget> on State<T> {
  final GlobalKey boundaryKey = GlobalKey();
  StreamSubscription<Map<String, dynamic>>? _sub;

  String? instanceId;
  StreamDeckScope? scope;
  StreamDeckActionController? actionController;
  bool _controllerDelivered = false;

  bool get actionAnimating;

  ValueChanged<StreamDeckActionController>? get onActionCreated;

  StreamDeckLayout get layout => scope!.layout;

  StreamDeckClient get client => scope!.client;

  void onActionEvent(Map<String, dynamic> msg) {
    final event = msg['event'] as String?;
    final payload = msg['payload'] as Map<String, dynamic>? ?? {};
    final controller = ensureController();

    switch (event) {
      case 'willAppear':
        updateRegistration();
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        controller.updateSettings(settings);
        controller.addEvent(sd.WillAppearEvent(settings));
      case 'didReceiveSettings':
        final settings = payload['settings'] as Map<String, dynamic>? ?? {};
        controller.updateSettings(settings);
      case 'sendToPlugin':
        controller.addEvent(sd.SendToPluginEvent(payload));
      case 'willDisappear':
        controller.addEvent(const sd.WillDisappearEvent());
        unregister();
      case 'keyDown':
        controller.addEvent(const sd.KeyDownEvent());
        markDirty();
      case 'keyUp':
        controller.addEvent(const sd.KeyUpEvent());
        markDirty();
      case 'dialRotate':
        final ticks = (payload['ticks'] as num?)?.toInt() ?? 0;
        controller.addEvent(sd.DialRotateEvent(ticks));
        markDirty();
      case 'dialDown':
        controller.addEvent(const sd.DialDownEvent());
        markDirty();
      case 'dialUp':
        controller.addEvent(const sd.DialUpEvent());
        markDirty();
      case 'touchTap':
        final tapPos = payload['tapPos'] as List<dynamic>?;
        final l = layout;
        final pos = tapPos != null && tapPos.length >= 2
            ? Offset((tapPos[0] as num).toDouble(), (tapPos[1] as num).toDouble())
            : l.touchCenter();
        controller.addEvent(sd.TouchTapEvent(pos));
        markDirty();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    scope = StreamDeckScope.of(context);
    updateRegistration();
  }

  @override
  void dispose() {
    unregister();
    _sub?.cancel();
    actionController?.dispose();
    actionController = null;
    super.dispose();
  }

  void didUpdateActionAnimating(bool oldAnimating) {
    if (oldAnimating == actionAnimating) {
      return;
    }
    final id = instanceId;
    if (id == null) {
      return;
    }

    if (scope?.raster == null) {
      return;
    }
    if (actionAnimating) {
      scope!.raster.startAnimating(id);
    } else {
      scope!.raster.stopAnimating(id);
    }
  }

  StreamDeckActionController ensureController() {
    var controller = actionController;
    if (controller == null) {
      controller = StreamDeckActionController();
      actionController = controller;
    }
    controller.client = scope?.client;
    controller.instanceId = widget.action.context;
    controller.actionId = widget.action.action;
    if (!_controllerDelivered) {
      _controllerDelivered = true;
      onActionCreated?.call(controller);
    }
    return controller;
  }

  void updateRegistration() {
    final s = scope;
    if (s == null) {
      return;
    }
    final newContext = widget.action.context;
    if (newContext == instanceId) {
      return;
    }
    unregister();
    instanceId = newContext;
    _sub = s.client.contextEvents(newContext).listen(onActionEvent);
    final actionContext = s.client.activeContexts[newContext];
    if (actionContext != null) {
      scope!.raster.registerAction(actionContext, boundaryKey);
    }
    if (actionAnimating) {
      scope!.raster.startAnimating(newContext);
    }
  }

  void unregister() {
    _sub?.cancel();
    _sub = null;
    if (instanceId != null) {
      scope?.raster.unregisterAction(instanceId!);
      instanceId = null;
    }
  }

  void markDirty() {
    final id = widget.action.context;
    final capture = scope?.raster;
    if (capture == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      capture.markDirty(id);
    });
  }
}

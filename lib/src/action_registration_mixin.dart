import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/stream_deck_action_controller.dart';
import 'package:streamdeck_flutter/src/stream_deck_layout.dart';
import 'package:streamdeck_flutter/src/stream_deck_scope.dart';

mixin ActionRegistrationMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey boundaryKey = GlobalKey();
  StreamSubscription<Map<String, dynamic>>? _sub;
  String? contextId;
  StreamDeckScope? scope;
  StreamDeckActionController? tileController;
  bool _controllerDelivered = false;

  String get tileContextId;

  bool get tileContinuous;

  void onTileEvent(Map<String, dynamic> msg);

  ValueChanged<StreamDeckActionController>? get onTileCreated;

  StreamDeckLayout get layout => scope!.layout;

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
    tileController?.dispose();
    tileController = null;
    super.dispose();
  }

  void didUpdateTileContinuous(bool oldContinuous) {
    if (oldContinuous == tileContinuous) return;
    final id = contextId;
    if (id == null) return;
    final capture = scope?.captureService;
    if (capture == null) return;
    if (tileContinuous) {
      capture.startContinuousCapture(id);
    } else {
      capture.stopContinuousCapture(id);
    }
  }

  StreamDeckActionController ensureController() {
    var controller = tileController;
    if (controller == null) {
      controller = StreamDeckActionController();
      tileController = controller;
    }
    if (!_controllerDelivered) {
      _controllerDelivered = true;
      onTileCreated?.call(controller);
    }
    return controller;
  }

  void updateRegistration() {
    final s = scope;
    if (s == null) {
      return;
    }
    final newId = tileContextId;
    if (newId == contextId) {
      return;
    }
    unregister();
    contextId = newId;
    _sub = s.client.contextEvents(newId).listen(onTileEvent);
    s.captureService.registerTile(newId, boundaryKey);
    if (tileContinuous) {
      s.captureService.startContinuousCapture(newId);
    }
  }

  void unregister() {
    _sub?.cancel();
    _sub = null;
    if (contextId != null) {
      scope?.captureService.unregisterTile(contextId!);
      contextId = null;
    }
  }

  void markDirty() {
    final id = contextId;
    if (id == null) {
      return;
    }
    final capture = scope?.captureService;
    if (capture == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      capture.markDirty(id);
    });
  }
}

import 'package:flutter/material.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/src/layout.dart';
import 'package:streamdeck_flutter/src/raster.dart';

class StreamDeck extends InheritedWidget {
  const StreamDeck({
    super.key,
    required this.client,
    required this.raster,
    required this.layout,
    this.action,
    required super.child,
  });

  final Client client;
  final Raster raster;
  final Layout layout;
  final ActionInfo? action;

  static StreamDeck of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<StreamDeck>();
    assert(result != null, 'No StreamDeck found in context');
    return result!;
  }

  static Raster rasterOf(BuildContext context) {
    return of(context).raster;
  }

  static Layout layoutOf(BuildContext context) {
    return of(context).layout;
  }

  /// The client for the action this [context] belongs to.
  static ActionClient clientOf(BuildContext context) {
    final sd = of(context);
    final action = sd.action;
    assert(action != null, 'clientOf needs a StreamDeck ancestor with an action');
    return sd.client.forAction(action!.context);
  }

  static ActionInfo? actionOf(BuildContext context) {
    return of(context).action;
  }

  @override
  bool updateShouldNotify(StreamDeck old) {
    return action != old.action || layout != old.layout || client != old.client;
  }
}

@optionalTypeArgs
mixin StreamDeckMixin<S extends StatefulWidget> on State<S> {
  Raster get raster => StreamDeck.rasterOf(context);

  ActionClient get client => StreamDeck.clientOf(context);

  Layout get layout => StreamDeck.layoutOf(context);

  ActionInfo? get action => StreamDeck.actionOf(context);
}

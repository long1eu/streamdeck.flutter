part of '../streamdeck_flutter.dart';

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
  final StreamDeckLayout layout;
  final ActionInfo? action;

  static StreamDeck of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<StreamDeck>();
    assert(result != null, 'No StreamDeck found in context');
    return result!;
  }

  static Raster rasterOf(BuildContext context) {
    return of(context).raster;
  }

  static StreamDeckLayout layoutOf(BuildContext context) {
    return of(context).layout;
  }

  static Client clientOf(BuildContext context) {
    return of(context).client;
  }

  static ActionInfo? actionOf(BuildContext context) {
    return of(context).action;
  }

  static DeviceInfo deviceOf(BuildContext context) {
    return of(context).client.setup.info;
  }

  /// Persists settings for the current action.
  static void save(BuildContext context, Map<String, dynamic> settings) {
    final sd = of(context);
    final ctx = sd.action?.context;
    if (ctx != null) {
      sd.client.setSettings(context: ctx, settings: settings);
    }
  }

  /// Shows an alert on the current action's key.
  static void alert(BuildContext context) {
    final sd = of(context);
    final ctx = sd.action?.context;
    if (ctx != null) {
      sd.client.showAlert(context: ctx);
    }
  }

  @override
  bool updateShouldNotify(StreamDeck old) {
    return action != old.action || layout != old.layout;
  }
}

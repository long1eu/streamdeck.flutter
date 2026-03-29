part of '../streamdeck_flutter.dart';

class StreamDeck extends InheritedWidget {
  const StreamDeck({
    super.key,
    required this.client,
    required this.raster,
    required this.layout,
    this.info,
    required super.child,
  });

  final StreamDeckClient client;
  final RasterService raster;
  final StreamDeckLayout layout;
  final ActionInfo? info;

  static StreamDeck of(BuildContext context) {
    final result =
        context.dependOnInheritedWidgetOfExactType<StreamDeck>();
    assert(result != null, 'No StreamDeck found in context');
    return result!;
  }

  static ActionInfo? actionOf(BuildContext context) {
    return of(context).info;
  }

  static RasterService rasterOf(BuildContext context) {
    return of(context).raster;
  }

  static StreamDeckLayout layoutOf(BuildContext context) {
    return of(context).layout;
  }

  static StreamDeckClient clientOf(BuildContext context) {
    return of(context).client;
  }

  static ValueNotifier<SdConnectionState> connectionOf(
    BuildContext context,
  ) {
    return of(context).client.connectionState;
  }

  @override
  bool updateShouldNotify(StreamDeck old) {
    return info != old.info ||
        raster != old.raster ||
        layout != old.layout ||
        client != old.client;
  }
}

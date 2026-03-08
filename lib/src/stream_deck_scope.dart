
part of '../streamdeck_flutter.dart';


class StreamDeckScope extends InheritedWidget {
  const StreamDeckScope({
    super.key,
    required this.client,
    required this.raster,
    required this.layout,
    required super.child,
  });

  final StreamDeckClient client;
  final RasterService raster;
  final StreamDeckLayout layout;

  static StreamDeckScope of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<StreamDeckScope>();
    assert(result != null, 'No StreamDeckScope found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(StreamDeckScope oldWidget) =>
      client != oldWidget.client || raster != oldWidget.raster || layout != oldWidget.layout;
}

class StreamDesk extends InheritedWidget {
  const StreamDesk({
    super.key,
    required this.info,
    required super.child,
    required this.raster,
    this.layout,
    this.client,
  });

  final ActionInfo? info;
  final RasterService? raster;
  final StreamDeckLayout? layout;
  final StreamDeckClient? client;

  static ActionInfo? actionOf(BuildContext context) {
    final StreamDesk? result = context.dependOnInheritedWidgetOfExactType<StreamDesk>();
    return result?.info;
  }

  static RasterService? rasterOf(BuildContext context) {
    final StreamDesk? result = context.dependOnInheritedWidgetOfExactType<StreamDesk>();
    return result?.raster;
  }

  static StreamDeckLayout? layoutOf(BuildContext context) {
    final StreamDesk? result = context.dependOnInheritedWidgetOfExactType<StreamDesk>();
    return result?.layout;
  }

  static StreamDeckClient? clientOf(BuildContext context) {
    final StreamDesk? result = context.dependOnInheritedWidgetOfExactType<StreamDesk>();
    return result?.client;
  }

  @override
  bool updateShouldNotify(StreamDesk old) {
    return info != old.info || raster != old.raster || layout != old.layout || client != old.client;
  }
}

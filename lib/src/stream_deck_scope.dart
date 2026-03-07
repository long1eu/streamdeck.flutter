import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/raster_service.dart';
import 'package:streamdeck_flutter/src/stream_deck_client.dart';
import 'package:streamdeck_flutter/src/stream_deck_layout.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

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

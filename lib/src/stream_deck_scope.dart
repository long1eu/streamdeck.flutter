import 'package:flutter/widgets.dart';
import 'package:streamdeck_flutter/src/frame_capture_service.dart';
import 'package:streamdeck_flutter/src/stream_deck_client.dart';
import 'package:streamdeck_flutter/src/stream_deck_layout.dart';

class StreamDeckScope extends InheritedWidget {
  const StreamDeckScope({
    super.key,
    required this.client,
    required this.captureService,
    required this.layout,
    this.encoderLayout,
    required super.child,
  });

  final StreamDeckClient client;
  final FrameCaptureService captureService;
  final StreamDeckLayout layout;
  final String? encoderLayout;

  static StreamDeckScope of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<StreamDeckScope>();
    assert(result != null, 'No StreamDeckScope found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(StreamDeckScope oldWidget) =>
      client != oldWidget.client ||
      captureService != oldWidget.captureService ||
      encoderLayout != oldWidget.encoderLayout;
}

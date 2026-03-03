import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/app.dart';
import 'package:flutter_remote_display/services/frame_capture_service.dart';
import 'package:flutter_remote_display/services/logger.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';
import 'package:flutter_remote_display/services/stream_deck_controller.dart';
import 'package:logging/logging.dart';

final _log = Logger('main');

void main(List<String> args) {
  WidgetsFlutterBinding.ensureInitialized();
  initLogging();

  _log.info('SD plugin args (${args.length}): $args');

  if (args.isEmpty) {
    _log.severe('No args received, exiting.');
    exit(1);
  }

  late final StreamDeckClient client;
  try {
    client = StreamDeckClient.fromArgs(args);
  } on ArgumentError catch (e) {
    _log.severe('Failed to parse SD args: $e');
    exit(1);
  }

  final capture = FrameCaptureService(
    boundaryKey: GlobalKey(),
  );
  final controller = StreamDeckController(
    client: client,
    capture: capture,
  );
  controller.connect();

  _log.info('Starting StreamDeckApp');
  runApp(StreamDeckApp(controller: controller));
}

import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_remote_display/app.dart';
import 'package:flutter_remote_display/services/logger.dart';
import 'package:flutter_remote_display/services/stream_deck_client.dart';

void main(List<String> args) {
  WidgetsFlutterBinding.ensureInitialized();

  sdLog('SD plugin args: $args');

  if (args.isEmpty) {
    sdLog(
      'No args received. Expected SD to launch with: '
      '-port <port> -pluginUUID <uuid> '
      '-registerEvent <event> -info <json>',
    );
    exit(1);
  }

  late final StreamDeckClient client;
  try {
    client = StreamDeckClient.fromArgs(args);
  } on ArgumentError catch (e) {
    sdLog('Failed to parse SD args: $e');
    exit(1);
  }

  runApp(StreamDeckApp(client: client));
}

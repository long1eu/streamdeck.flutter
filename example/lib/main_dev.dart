import 'dart:io';

import 'package:streamdeck_flutter_example/main.dart' as app;

/// Dev entrypoint that reads SD args from environment variables,
/// avoiding flutter's --dart-entrypoint-args comma-splitting issue.
///
/// Expected env vars: SD_PORT, SD_UUID, SD_REGISTER, SD_INFO
void main(List<String> args) {
  final port = Platform.environment['SD_PORT'];
  final uuid = Platform.environment['SD_UUID'];
  final register = Platform.environment['SD_REGISTER'];
  final info = Platform.environment['SD_INFO'];

  if (port == null || uuid == null || register == null || info == null) {
    stderr.writeln('Missing env vars: SD_PORT, SD_UUID, SD_REGISTER, SD_INFO');
    exit(1);
  }

  app.main(['-port', port, '-pluginUUID', uuid, '-registerEvent', register, '-info', info]);
}

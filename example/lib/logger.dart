import 'dart:developer';
import 'dart:io';

import 'package:logging/logging.dart';

late IOSink _logSink;

void initLogging() {
  _logSink = File('app.log').openWrite(mode: FileMode.append);
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    final line =
        '[${record.time.toIso8601String()}] '
        '${record.loggerName}: ${record.message}';

    _logSink.writeln(line);

    log(
      record.message,
      time: record.time,
      sequenceNumber: record.sequenceNumber,
      level: record.level.value,
      name: record.loggerName,
      zone: record.zone,
      error: record.error,
      stackTrace: record.stackTrace,
    );
  });
}

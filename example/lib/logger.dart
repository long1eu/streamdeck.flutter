import 'dart:developer';
import 'dart:io';

import 'package:logging/logging.dart';

late IOSink _logSink;

void initLogging() {
  _logSink = File('app.log').openWrite(mode: FileMode.append);
  Logger.root.level = Level.CONFIG;
  Logger.root.onRecord.listen((record) {
    final buffer = StringBuffer()
      ..write('[${record.time.toIso8601String()}] ')
      ..write('${record.loggerName}: ${record.message}');
    if (record.error != null) {
      buffer.write(' ${record.error}');
    }
    if (record.stackTrace != null) {
      buffer
        ..writeln()
        ..write(record.stackTrace);
    }

    final line = buffer.toString();
    _logSink.writeln(line);
    // ignore: avoid_print
    print(line);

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

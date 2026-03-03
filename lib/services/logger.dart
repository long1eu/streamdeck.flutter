import 'dart:io';

final _logFile = File('/tmp/flutter_sd_debug.log');

void sdLog(String message) {
  final ts = DateTime.now().toIso8601String();
  _logFile.writeAsStringSync(
    '[$ts] $message\n',
    mode: FileMode.append,
  );
}

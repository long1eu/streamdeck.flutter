import 'dart:convert';
import 'dart:core';
import 'dart:io';

import 'package:logging/logging.dart';

final log = Logger('streamdeck_flutter');

String buildProduct(String mode) => switch (mode) {
  'debug' => 'Debug',
  'profile' => 'Profile',
  _ => 'Release',
};

void step(String msg) => stdout.writeln(msg);

void exec(String cmd, List<String> args) {
  log.fine('\$ $cmd ${args.join(' ')}');
  final result = Process.runSync(cmd, args);
  if (result.stdout case final String out when out.isNotEmpty) {
    log.fine(out);
  }
  if (result.exitCode != 0) {
    stderr.writeln('Command failed: $cmd ${args.join(' ')}');
    stderr.write(result.stderr);
    exit(result.exitCode);
  }
}

Iterable<Directory> pluginDirs() sync* {
  final buildDir = Directory('build');
  if (!buildDir.existsSync()) return;
  for (final entity in buildDir.listSync()) {
    if (entity is Directory && entity.path.endsWith('.sdPlugin')) {
      yield entity;
    }
  }
}

String? readPluginUuid() {
  for (final dir in pluginDirs()) {
    final manifest = File('${dir.path}/manifest.json');
    if (manifest.existsSync()) {
      try {
        final json = jsonDecode(manifest.readAsStringSync());
        return json['UUID'] as String?;
      } on Exception catch (_) {}
    }
  }
  return null;
}

File? findVmServiceFile() {
  for (final dir in pluginDirs()) {
    final file = File('${dir.path}/.vm_service');
    if (file.existsSync()) return file;
  }
  return null;
}

File? findLogFile() {
  final local = File('app.log');
  if (local.existsSync()) return local;
  for (final dir in pluginDirs()) {
    final file = File('${dir.path}/app.log');
    if (file.existsSync()) return file;
  }
  return null;
}

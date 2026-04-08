/// Stream Deck Flutter CLI.
///
/// Usage:
///   dart run streamdeck_flutter build [options]
///   dart run streamdeck_flutter run [options]
library;

import 'dart:io';

import 'package:args/command_runner.dart';

import 'src/build_command.dart';
import 'src/run_command.dart';

Future<void> main(List<String> args) async {
  final runner = CommandRunner<void>('streamdeck_flutter', 'Stream Deck Flutter CLI.')
    ..addCommand(BuildCommand())
    ..addCommand(RunCommand());

  try {
    await runner.run(args);
  } on UsageException catch (e) {
    stderr.writeln(e.message);
    stderr.writeln();
    stderr.writeln(e.usage);
    exit(64);
  }
}

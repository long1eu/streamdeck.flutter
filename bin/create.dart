/// Scaffolds a new Stream Deck action in the consumer's project.
///
/// Usage:
///   dart run streamdeck_flutter:create <snake_case_name>
///       [--keypad-only | --encoder-only]
library;

import 'dart:io';

import 'package:args/args.dart';
import 'package:args/command_runner.dart';
import 'package:streamdeck_flutter/src/scaffolder.dart';

final _runner = CommandRunner<void>(
  'Streamdeck Flutter',
  'Scaffold a new Stream Deck action.',
)..addCommand(_CreateCommand());

Future<void> main(List<String> args) async {
  // CommandRunner expects a subcommand; inject 'create' so the user
  // can just run `dart run streamdeck_flutter:create my_action`.
  try {
    await _runner.run(['create', ...args]);
  } on UsageException catch (e) {
    stderr.writeln(e.message);
    stderr.writeln();
    stderr.writeln(e.usage);
    exit(64);
  }
}

class _CreateCommand extends Command<void> {
  _CreateCommand() {
    argParser
      ..addFlag(
        'keypad-only',
        negatable: false,
        help: 'Generate only a Keypad action (no encoder support).',
      )
      ..addFlag(
        'encoder-only',
        negatable: false,
        help: 'Generate only an Encoder action (no keypad support).',
      );
  }

  @override
  String get name => 'create';

  @override
  String get description => 'Scaffold a new Stream Deck action.\n'
      '\n'
      'Generated files:\n'
      '  lib/widgets/<name>.dart             Action widget\n'
      '  lib/widgets/<name>_settings.dart    Freezed settings class\n'
      '  lib/actions.dart                    UUID constant (appended)\n'
      '  streamdeck/manifest.json            Action entry (appended)';

  @override
  String get invocation =>
      'dart run streamdeck_flutter:create <name> [options]';

  @override
  Future<void> run() async {
    final rest = argResults!.rest;
    if (rest.isEmpty) {
      usageException('Missing action name.');
    }
    if (rest.length > 1) {
      usageException('Expected exactly one action name.');
    }

    final snakeName = rest.first;
    if (!validateSnakeName(snakeName)) {
      usageException(
        'Name must be lowercase snake_case (e.g., my_counter).',
      );
    }

    final keypadOnly = argResults!.flag('keypad-only');
    final encoderOnly = argResults!.flag('encoder-only');
    if (keypadOnly && encoderOnly) {
      usageException(
        'Cannot use both --keypad-only and --encoder-only.',
      );
    }

    final hasKeypad = !encoderOnly;
    final hasEncoder = !keypadOnly;
    final pascalName = snakeToPascal(snakeName);
    final kebabName = snakeToKebab(snakeName);

    final packageName = _readPackageName();
    final manifestFile = _findManifest();
    final manifestJson = manifestFile.readAsStringSync();
    final baseUuid = _extractBaseUuid(manifestJson);
    final uuid = '$baseUuid.$kebabName';

    _checkUuidCollision(manifestJson, uuid);

    final widgetFile = File('lib/widgets/$snakeName.dart');
    if (widgetFile.existsSync()) {
      usageException('${widgetFile.path} already exists.');
    }

    _writeFile(
      widgetFile,
      generateWidgetSource(
        packageName: packageName,
        snakeName: snakeName,
        pascalName: pascalName,
        hasKeypad: hasKeypad,
        hasEncoder: hasEncoder,
      ),
    );

    _writeFile(
      File('lib/widgets/${snakeName}_settings.dart'),
      generateSettingsSource(
        snakeName: snakeName,
        pascalName: pascalName,
      ),
    );

    _appendUuid(pascalName, uuid);

    final entry = generateManifestEntry(
      pascalName: pascalName,
      uuid: uuid,
      hasKeypad: hasKeypad,
      hasEncoder: hasEncoder,
    );
    manifestFile.writeAsStringSync(
      insertManifestEntry(manifestJson, entry),
    );
    stdout.writeln('Updated ${manifestFile.path}');

    _printNextSteps(snakeName, pascalName, packageName);
  }
}

String _readPackageName() {
  final pubspec = File('pubspec.yaml');
  if (!pubspec.existsSync()) {
    stderr.writeln('Error: No pubspec.yaml found. Run from project root.');
    exit(1);
  }
  final match = RegExp(r'^name:\s*(\S+)', multiLine: true)
      .firstMatch(pubspec.readAsStringSync());
  if (match == null) {
    stderr.writeln('Error: Could not read package name from pubspec.yaml.');
    exit(1);
  }
  return match.group(1)!;
}

File _findManifest() {
  final file = File('streamdeck/manifest.json');
  if (!file.existsSync()) {
    stderr.writeln(
      'Error: No streamdeck/manifest.json found. '
      'Run from your project root.',
    );
    exit(1);
  }
  return file;
}

String _extractBaseUuid(String manifestJson) {
  final match = RegExp(r'"UUID"\s*:\s*"([^"]+)"').firstMatch(manifestJson);
  if (match == null) {
    stderr.writeln('Error: Could not find UUID in manifest.json.');
    exit(1);
  }
  return match.group(1)!;
}

void _checkUuidCollision(String manifestJson, String uuid) {
  if (manifestJson.contains('"$uuid"')) {
    stderr.writeln(
      'Error: Action UUID "$uuid" already exists in manifest.json.',
    );
    exit(1);
  }
}

void _writeFile(File file, String content) {
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(content);
  stdout.writeln('Created ${file.path}');
}

void _appendUuid(String pascalName, String uuid) {
  final file = File('lib/actions.dart');
  final line = generateUuidLine(pascalName: pascalName, uuid: uuid);

  if (file.existsSync()) {
    final existing = file.readAsStringSync();
    file.writeAsStringSync('$existing$line\n');
  } else {
    file.writeAsStringSync(
      '/// Action UUIDs matching streamdeck/manifest.json.\n'
      '$line\n',
    );
  }
  stdout.writeln('Updated ${file.path}');
}

void _printNextSteps(
  String snakeName,
  String pascalName,
  String packageName,
) {
  stdout.writeln();
  stdout.writeln('Next steps:');
  stdout.writeln(
    '  1. Run: flutter pub run build_runner build '
    '--delete-conflicting-outputs',
  );
  stdout.writeln('  2. Add to your builder map in main.dart:');
  stdout.writeln(
    '       action$pascalName: (context, action) =>'
    ' ${pascalName}Action(action: action),',
  );
  stdout.writeln('  3. Add the import:');
  stdout.writeln(
    "       import 'package:$packageName/widgets/$snakeName.dart';",
  );
}

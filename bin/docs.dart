/// Generates a README with plugin actions and setup instructions.
///
/// Usage:
///   flutter pub run streamdeck_flutter:docs
library;

import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';

final _parser = ArgParser()
  ..addOption(
    'manifest',
    abbr: 'm',
    help: 'Path to manifest.json (auto-detected from build dir).',
  )
  ..addOption(
    'output',
    abbr: 'o',
    defaultsTo: 'README.md',
    help: 'Output file path.',
  )
  ..addFlag(
    'help',
    abbr: 'h',
    negatable: false,
    help: 'Show this help message.',
  );

void main(List<String> args) {
  final results = _parser.parse(args);

  if (results.flag('help')) {
    stdout.writeln('''
Generate a README with plugin actions and setup instructions.

Usage: flutter pub run streamdeck_flutter:docs [options]

Options:
${_parser.usage}''');
    exit(0);
  }

  final outputPath = results['output'] as String;

  // Find manifest.json.
  var manifestPath = results['manifest'] as String?;
  if (manifestPath == null) {
    // Auto-detect from build directory.
    final buildDir = Directory('build');
    if (buildDir.existsSync()) {
      for (final entity in buildDir.listSync()) {
        if (entity is Directory && entity.path.endsWith('.sdPlugin')) {
          final f = File('${entity.path}/manifest.json');
          if (f.existsSync()) {
            manifestPath = f.path;
            break;
          }
        }
      }
    }
  }

  if (manifestPath == null || !File(manifestPath).existsSync()) {
    stderr.writeln(
      'Error: manifest.json not found. '
      'Run "flutter pub run streamdeck_flutter:build" first.',
    );
    exit(1);
  }

  final manifest = jsonDecode(File(manifestPath).readAsStringSync())
      as Map<String, dynamic>;
  final readme = _generateReadme(manifest);
  File(outputPath).writeAsStringSync(readme);
  stdout.writeln('Generated $outputPath');
}

String _generateReadme(Map<String, dynamic> manifest) {
  final name = manifest['Name'] as String;
  final description = manifest['Description'] as String? ?? '';
  final version = manifest['Version'] as String? ?? '';
  final author = manifest['Author'] as String? ?? '';
  final actions = manifest['Actions'] as List<dynamic>;

  final buf = StringBuffer()
    ..writeln('# $name')
    ..writeln()
    ..writeln(description)
    ..writeln();

  if (version.isNotEmpty || author.isNotEmpty) {
    if (version.isNotEmpty) buf.writeln('**Version:** $version  ');
    if (author.isNotEmpty) buf.writeln('**Author:** $author  ');
    buf.writeln();
  }

  buf
    ..writeln('## Actions')
    ..writeln();

  for (final action in actions.cast<Map<String, dynamic>>()) {
    final aName = action['Name'] as String;
    final tooltip = action['Tooltip'] as String? ?? '';
    final controllers =
        (action['Controllers'] as List<dynamic>?)?.cast<String>() ?? [];
    final encoder = action['Encoder'] as Map<String, dynamic>?;
    final trigger = encoder?['TriggerDescription']
        as Map<String, dynamic>?;

    buf
      ..writeln('### $aName')
      ..writeln()
      ..writeln(tooltip)
      ..writeln()
      ..writeln(
        '**Controllers:** ${controllers.join(', ')}  ',
      );

    if (trigger != null) {
      buf.writeln();
      buf.writeln('| Input | Action |');
      buf.writeln('|-------|--------|');
      for (final entry in trigger.entries) {
        buf.writeln('| ${entry.key} | ${entry.value} |');
      }
    }

    buf.writeln();
  }

  buf
    ..writeln('## Setup')
    ..writeln()
    ..writeln('```bash')
    ..writeln('# Build and install')
    ..writeln('flutter pub run streamdeck_flutter:build')
    ..writeln()
    ..writeln('# Build for release (no DevTools)')
    ..writeln('flutter pub run streamdeck_flutter:build -m release')
    ..writeln('```')
    ..writeln();

  return buf.toString();
}

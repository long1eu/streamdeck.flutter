/// Builds and installs the Stream Deck plugin bundle.
///
/// Usage:
///   dart run streamdeck_flutter:build [options]
library;

import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';

final _parser = ArgParser()
  ..addOption('assets', abbr: 'a', defaultsTo: 'assets', help: 'Path to assets directory.')
  ..addOption(
    'mode',
    abbr: 'm',
    defaultsTo: 'profile',
    allowed: ['debug', 'profile', 'release'],
    help:
        'Build mode. Profile (default) enables DevTools '
        'with release-like performance.',
  )
  ..addOption('log-file', abbr: 'l', help: 'File path to write build logs to.')
  ..addFlag('no-restart', negatable: false, help: 'Skip restarting the Stream Deck app.')
  ..addFlag('help', abbr: 'h', negatable: false, help: 'Show this help message.');

Future<void> main(List<String> args) async {
  final results = _parser.parse(args);

  if (results.flag('help')) {
    _printUsage();
    exit(0);
  }

  final assetsDir = results['assets'] as String;
  final mode = results['mode'] as String;
  final logFilePath = results['log-file'] as String?;
  final noRestart = results.flag('no-restart');

  if (logFilePath != null) {
    _logSink = File(logFilePath).openWrite();
  }

  // Must run from the Flutter project directory.
  if (!File('pubspec.yaml').existsSync()) {
    stderr.writeln('Error: No pubspec.yaml found. Run from project root.');
    exit(1);
  }

  // Read binary name from pubspec.
  final pubspec = File('pubspec.yaml').readAsStringSync();
  final packageName = RegExp(r'^name:\s*(\S+)', multiLine: true).firstMatch(pubspec)?.group(1);
  if (packageName == null) {
    stderr.writeln('Error: Could not read package name.');
    exit(1);
  }

  // Build the macOS app.
  _step('Building Flutter macOS app ($mode)...');
  _run('flutter', ['build', 'macos', '--$mode']);

  // Assemble the bundle. We need to seed the manifest first to
  // get the plugin ID, so we create a temp dir, seed, read the
  // ID, then assemble the final bundle.
  _step('Seeding manifest to discover plugin ID...');
  final tempDir = Directory('build/sd_temp')..createSync(recursive: true);

  // Copy app to temp.
  _run('cp', [
    '-R',
    'build/macos/Build/Products/${_buildProduct(mode)}/$packageName.app',
    '${tempDir.path}/$packageName.app',
  ]);

  final binary =
      '${tempDir.path}/$packageName.app'
      '/Contents/MacOS/$packageName';
  final manifestPath = '${tempDir.path}/manifest.json';

  // Start the binary — it writes manifest.json then tries to
  // connect (fails on port 0, which is fine).
  final proc = await Process.start(binary, [
    '-port',
    '0',
    '-pluginUUID',
    'seed',
    '-registerEvent',
    'register',
    '-info',
    '{"application":{"font":"","language":"en","platform":"mac","platformVersion":"","version":""},"colors":{},"devicePixelRatio":1,"devices":[],"plugin":{"uuid":"seed","version":"0"}}',
  ]);

  // Wait for manifest to appear (up to 5s).
  for (var i = 0; i < 50; i++) {
    if (File(manifestPath).existsSync()) break;
    sleep(const Duration(milliseconds: 100));
  }
  proc.kill();
  // Also kill by PID in case kill() didn't work (macOS).
  Process.runSync('kill', ['-9', '${proc.pid}']);

  if (!File(manifestPath).existsSync()) {
    stderr.writeln('Error: manifest.json was not generated.');
    exit(1);
  }

  // Read plugin ID from manifest.
  final manifestContent = File(manifestPath).readAsStringSync();
  final pluginId = RegExp(r'"UUID"\s*:\s*"([^"]+)"').firstMatch(manifestContent)?.group(1);
  if (pluginId == null) {
    stderr.writeln('Error: Could not read UUID from manifest.');
    exit(1);
  }

  final outputDir = 'build/$pluginId.sdPlugin';
  _step('Assembling $outputDir...');

  // Clean and create output dir.
  final outDir = Directory(outputDir);
  if (outDir.existsSync()) {
    outDir.deleteSync(recursive: true);
  }
  outDir.createSync(recursive: true);

  // Copy assets.
  _run('cp', ['-R', assetsDir, '$outputDir/$assetsDir']);

  // Write default canvas layout.
  _writeDefaultLayout(outputDir, assetsDir);

  // Copy app.
  _run('cp', [
    '-R',
    'build/macos/Build/Products/${_buildProduct(mode)}/$packageName.app',
    '$outputDir/$packageName.app',
  ]);

  // Move seeded manifest.
  File(manifestPath).copySync('$outputDir/manifest.json');

  // Clean temp.
  tempDir.deleteSync(recursive: true);

  // Link and restart.
  _step('Linking plugin...');
  _run('streamdeck', ['link', outputDir]);

  if (!noRestart) {
    _step('Restarting Stream Deck...');
    _run('streamdeck', ['restart', pluginId]);

    if (mode != 'release') {
      _step('Waiting for VM service...');
      final logFile = File('$outputDir/app.log');
      String? vmServiceUrl;
      for (var i = 0; i < 30; i++) {
        sleep(const Duration(milliseconds: 500));
        if (!logFile.existsSync()) continue;
        final log = logFile.readAsStringSync();
        final m = RegExp(r'VM Service: (http\S+)').firstMatch(log);
        if (m != null) {
          vmServiceUrl = m.group(1);
          break;
        }
      }
      if (vmServiceUrl != null) {
        stdout.writeln('VM Service: $vmServiceUrl');
        _step('Starting DevTools...');
        final devtools = await Process.start('dart', ['devtools', '--vm-uri=$vmServiceUrl']);
        // Print all output until we see the DevTools URL.
        devtools.stderr.transform(const SystemEncoding().decoder).listen(stderr.write);
        await for (final line
            in devtools.stdout.transform(const SystemEncoding().decoder).transform(const LineSplitter())) {
          stdout.writeln(line);
          if (line.contains('Serving DevTools')) break;
        }
      }
    }
  }

  _step('Done: $outputDir');
  await _logSink?.flush();
  await _logSink?.close();
}

String _buildProduct(String mode) => switch (mode) {
  'debug' => 'Debug',
  'profile' => 'Profile',
  _ => 'Release',
};

IOSink? _logSink;

void _step(String msg) {
  stdout.writeln(msg);
  _logSink?.writeln(msg);
}

void _run(String cmd, List<String> args) {
  _logSink?.writeln('\$ $cmd ${args.join(' ')}');
  final result = Process.runSync(cmd, args);
  if (result.stdout case final String out when out.isNotEmpty) {
    _logSink?.write(out);
  }
  if (result.exitCode != 0) {
    final errMsg = 'Command failed: $cmd ${args.join(' ')}';
    stderr.writeln(errMsg);
    stderr.write(result.stderr);
    _logSink?.writeln(errMsg);
    _logSink?.write(result.stderr);
    _logSink?.flush();
    exit(result.exitCode);
  }
}

void _writeDefaultLayout(String outputDir, String assetsDir) {
  final layoutsDir = Directory('$outputDir/$assetsDir/layouts');
  layoutsDir.createSync(recursive: true);

  final canvasFile = File('${layoutsDir.path}/canvas.json');
  if (!canvasFile.existsSync()) {
    canvasFile.writeAsStringSync('''{
  "\$schema": "https://schemas.elgato.com/streamdeck/plugins/layout.json",
  "id": "canvas-layout",
  "items": [
    {
      "key": "canvas",
      "type": "pixmap",
      "rect": [0, 0, 200, 100]
    }
  ]
}
''');
  }
}

void _printUsage() {
  stdout.writeln('''
Build and install a Stream Deck plugin bundle.

Usage: dart run streamdeck_flutter:build [options]

Options:
${_parser.usage}''');
}

import 'dart:io';

import 'package:args/command_runner.dart';

import 'helpers.dart';

class BuildCommand extends Command<void> {
  BuildCommand() {
    argParser
      ..addOption('uuid', abbr: 'i', help: 'Plugin UUID (e.g. com.example.my-plugin).', mandatory: true)
      ..addOption('assets', abbr: 'a', defaultsTo: 'assets', help: 'Path to assets directory.')
      ..addOption(
        'mode',
        abbr: 'm',
        defaultsTo: 'profile',
        allowed: ['debug', 'profile', 'release'],
        help: 'Build mode.',
      )
      ..addFlag('no-restart', negatable: false, help: 'Skip restarting the Stream Deck app.');
  }

  @override
  String get name => 'build';

  @override
  String get description => 'Build, bundle, link, and restart the Stream Deck plugin.';

  @override
  Future<void> run() async {
    final pluginId = argResults!['uuid'] as String;
    final assetsDir = argResults!['assets'] as String;
    final mode = argResults!['mode'] as String;
    final noRestart = argResults!.flag('no-restart');

    if (!File('pubspec.yaml').existsSync()) {
      stderr.writeln('Error: No pubspec.yaml found. Run from project root.');
      exit(1);
    }

    final pubspec = File('pubspec.yaml').readAsStringSync();
    final packageName = RegExp(r'^name:\s*(\S+)', multiLine: true).firstMatch(pubspec)?.group(1);
    if (packageName == null) {
      stderr.writeln('Error: Could not read package name.');
      exit(1);
    }

    step('Building Flutter macOS app ($mode)...');
    final buildResult = await Process.run('flutter', ['build', 'macos', '--$mode']);
    stdout.write(buildResult.stdout);
    if (buildResult.exitCode != 0) {
      stderr.write(buildResult.stderr);
      exit(buildResult.exitCode);
    }

    final outputDir = 'build/$pluginId.sdPlugin';
    step('Assembling $outputDir...');

    final outDir = Directory(outputDir);
    if (outDir.existsSync()) outDir.deleteSync(recursive: true);
    outDir.createSync(recursive: true);

    // Copy assets and generate canvas layout.
    exec('cp', ['-R', assetsDir, '$outputDir/$assetsDir']);
    _writeDefaultLayout(outputDir, assetsDir);

    // Copy the built app.
    exec('cp', [
      '-R',
      'build/macos/Build/Products/${buildProduct(mode)}/$packageName.app',
      '$outputDir/$packageName.app',
    ]);

    // Write a minimal manifest so the SD app can launch the plugin.
    // The plugin overwrites it on startup with the full manifest
    // generated from the Manifest Dart object.
    final manifestFile = File('$outputDir/manifest.json');
    if (!manifestFile.existsSync()) {
      step('Writing bootstrap manifest...');
      manifestFile.writeAsStringSync('{"UUID":"$pluginId",'
          '"Name":"$pluginId",'
          '"Version":"0.0.0.0",'
          '"CodePath":"$packageName.app/Contents/MacOS/$packageName",'
          '"SDKVersion":2,'
          '"OS":[{"Platform":"mac","MinimumVersion":"10.15"}],'
          '"Software":{"MinimumVersion":"6.9"},'
          '"Actions":[]}\n');
    }

    // Link and restart.
    step('Linking plugin...');
    final linkResult = Process.runSync('streamdeck', ['link', outputDir]);
    if (linkResult.exitCode != 0) {
      final err = linkResult.stderr.toString();
      if (!err.contains('already installed')) {
        stderr.writeln('Link failed: $err');
        exit(linkResult.exitCode);
      }
      step('Already linked.');
    }

    if (!noRestart) {
      step('Restarting Stream Deck...');
      exec('streamdeck', ['restart', pluginId]);
    }

    step('Done: ${outDir.absolute.path}');
  }
}

void _writeDefaultLayout(String outputDir, String assetsDir) {
  final layoutsDir = Directory('$outputDir/$assetsDir/layouts');
  layoutsDir.createSync(recursive: true);

  File('${layoutsDir.path}/canvas.json').writeAsStringSync('''{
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

import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';

import 'helpers.dart';

const mockManifest =
    '{"application":{"font":"","language":"en","platform":"mac","platformVersion":"","version":""},"colors":{},"devicePixelRatio":1,"devices":[],"plugin":{"uuid":"seed","version":"0"}}';

class BuildCommand extends Command<void> {
  BuildCommand() {
    argParser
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

  void writeDefaultLayout(String outputDir, String assetsDir) {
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

  @override
  Future<void> run() async {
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

    step('Seeding manifest to discover plugin ID...');
    final tempDir = Directory('build/sd_temp')..createSync(recursive: true);

    exec('cp', [
      '-R',
      'build/macos/Build/Products/${buildProduct(mode)}/$packageName.app',
      '${tempDir.path}/$packageName.app',
    ]);

    final binary = '${tempDir.path}/$packageName.app/Contents/MacOS/$packageName';
    final manifestPath = '${tempDir.path}/manifest.json';

    final proc = await Process.start(binary, [
      '-port',
      '0',
      '-pluginUUID',
      'seed',
      '-registerEvent',
      'register',
      '-info',
      mockManifest,
    ]);

    for (var i = 0; i < 50; i++) {
      if (File(manifestPath).existsSync()) break;
      sleep(const Duration(milliseconds: 100));
    }
    proc.kill();
    Process.runSync('kill', ['-9', '${proc.pid}']);

    if (!File(manifestPath).existsSync()) {
      stderr.writeln('Error: manifest.json was not generated.');
      exit(1);
    }

    final manifestContent = File(manifestPath).readAsStringSync();
    final manifest = jsonDecode(manifestContent);
    final pluginId = manifest['UUID'] as String?;
    if (pluginId == null) {
      stderr.writeln('Error: Could not read UUID from manifest.');
      exit(1);
    }

    final outputDir = 'build/$pluginId.sdPlugin';
    step('Assembling $outputDir...');

    final outDir = Directory(outputDir);
    if (outDir.existsSync()) outDir.deleteSync(recursive: true);
    outDir.createSync(recursive: true);

    exec('cp', ['-R', assetsDir, '$outputDir/$assetsDir']);
    writeDefaultLayout(outputDir, assetsDir);

    exec('cp', [
      '-R',
      'build/macos/Build/Products/${buildProduct(mode)}/$packageName.app',
      '$outputDir/$packageName.app',
    ]);

    File(manifestPath).copySync('$outputDir/manifest.json');
    tempDir.deleteSync(recursive: true);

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

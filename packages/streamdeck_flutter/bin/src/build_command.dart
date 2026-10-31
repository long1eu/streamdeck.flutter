import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:standard_message_codec/standard_message_codec.dart';

import 'helpers.dart';

class BuildCommand extends Command<void> {
  BuildCommand() {
    argParser
      ..addOption('uuid', abbr: 'i', help: 'Plugin UUID (e.g. com.example.my-plugin).', mandatory: true)
      ..addOption(
        'mode',
        abbr: 'm',
        defaultsTo: 'profile',
        allowed: ['debug', 'profile', 'release'],
        help: 'Build mode.',
      )
      ..addFlag('no-restart', negatable: false, help: 'Skip restarting the Stream Deck app.')
      ..addFlag(
        'no-link',
        negatable: false,
        help: 'Only assemble the bundle: leave the Stream Deck app alone. Use this to run it in the simulator.',
      );
  }

  @override
  String get name => 'build';

  @override
  String get description => 'Build, bundle, link, and restart the Stream Deck plugin.';

  @override
  Future<void> run() async {
    final pluginId = argResults!['uuid'] as String;
    final mode = argResults!['mode'] as String;
    final noRestart = argResults!.flag('no-restart');
    final noLink = argResults!.flag('no-link');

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

    final appName = '$packageName.app';
    final appBuildPath = 'build/macos/Build/Products/${buildProduct(mode)}/$appName';
    final outputDir = 'build/streamdeck/$pluginId.sdPlugin';
    step('Assembling $outputDir...');

    final outDir = Directory(outputDir);
    // Preserve manifest.json across rebuilds so we don't re-write the
    // bootstrap manifest every time (which triggers a double restart).
    String? existingManifest;
    final manifestPath = '$outputDir/manifest.json';
    if (File(manifestPath).existsSync()) {
      existingManifest = File(manifestPath).readAsStringSync();
    }
    if (outDir.existsSync()) outDir.deleteSync(recursive: true);
    outDir.createSync(recursive: true);
    if (existingManifest != null) {
      File(manifestPath).writeAsStringSync(existingManifest);
    }

    // Copy the built app.
    exec('cp', ['-R', appBuildPath, '$outputDir/$appName']);

    // Read asset manifest to discover asset paths.
    final flutterAssets = '$outputDir/$appName/Contents/Frameworks/App.framework/Versions/A/Resources/flutter_assets';
    final assetPaths = _readAssetManifest('$flutterAssets/AssetManifest.bin');

    // Symlink user assets from flutter_assets to the plugin root.
    // The SD app reads icons/layouts relative to the .sdPlugin root.
    for (final assetPath in assetPaths) {
      // Skip package assets — they use a different prefix.
      if (assetPath.startsWith('packages/')) continue;

      final source = File('$flutterAssets/$assetPath');
      if (!source.existsSync()) continue;

      final target = File('$outputDir/$assetPath');
      target.parent.createSync(recursive: true);
      Link(target.path).createSync(source.absolute.path);
    }

    // Symlink canvas.json from the package asset.
    final canvasSource = File('$flutterAssets/packages/streamdeck_flutter/assets/canvas.json');
    if (canvasSource.existsSync()) {
      // Discover the assets dir from user assets (first dir segment).
      final assetsDir =
          assetPaths.where((p) => !p.startsWith('packages/')).map((p) => p.split('/').first).firstOrNull ?? 'assets';

      final layoutsDir = Directory('$outputDir/$assetsDir/layouts');
      layoutsDir.createSync(recursive: true);
      final canvasTarget = File('${layoutsDir.path}/canvas.json');
      if (!canvasTarget.existsSync()) {
        Link(canvasTarget.path).createSync(canvasSource.absolute.path);
      }
    }

    // Write a bootstrap manifest so the SD app can launch the plugin.
    // The plugin overwrites it on first startup with the full manifest
    // (including all actions, encoder configs, etc). The build command
    // detects the change and restarts automatically.
    final manifestFile = File('$outputDir/manifest.json');
    if (!manifestFile.existsSync()) {
      step('Writing bootstrap manifest (first install)...');
      manifestFile.writeAsStringSync(
        '{"UUID":"$pluginId",'
        '"Name":"$pluginId (initializing...)",'
        '"Description":"First launch — actions will appear after restart.",'
        '"Version":"0.0.0.0",'
        '"Icon":"$appName/Contents/Frameworks/App.framework/Versions/A/Resources/flutter_assets/${assetPaths.where((p) => !p.startsWith('packages/')).firstOrNull ?? 'icon'}",'
        '"CodePath":"$appName/Contents/MacOS/$packageName",'
        '"SDKVersion":2,'
        '"OS":[{"Platform":"mac","MinimumVersion":"12"}],'
        '"Software":{"MinimumVersion":"6.9"},'
        '"Actions":[]}\n',
      );
    }

    if (noLink) {
      step('Done: ${outDir.absolute.path}');
      return;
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
      // Save manifest hash before restart. The plugin overwrites the
      // manifest on launch — if it changes, restart again so the SD
      // app picks up the new actions/settings.
      final manifestFile = File('$outputDir/manifest.json');
      final hashBefore = manifestFile.existsSync() ? manifestFile.readAsStringSync().hashCode : 0;

      step('Restarting Stream Deck...');
      exec('streamdeck', ['restart', pluginId]);

      // Wait for the plugin to write the manifest (up to 5s).
      for (var i = 0; i < 50; i++) {
        sleep(const Duration(milliseconds: 100));
        if (manifestFile.existsSync() && manifestFile.readAsStringSync().hashCode != hashBefore) break;
      }

      if (manifestFile.existsSync() && manifestFile.readAsStringSync().hashCode != hashBefore) {
        step('Manifest changed — restarting again...');
        exec('streamdeck', ['restart', pluginId]);
      }
    }

    step('Done: ${outDir.absolute.path}');
  }
}

List<String> _readAssetManifest(String path) {
  final file = File(path);
  if (!file.existsSync()) return [];
  final bytes = file.readAsBytesSync();
  final decoded = const StandardMessageCodec().decodeMessage(.sublistView(bytes));
  if (decoded is Map) {
    return decoded.keys.cast<String>().toList();
  }
  return [];
}

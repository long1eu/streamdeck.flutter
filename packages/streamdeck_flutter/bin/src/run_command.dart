import 'dart:io';

import 'package:args/command_runner.dart';

import 'helpers.dart';

class RunCommand extends Command<void> {
  RunCommand() {
    argParser
      ..addOption('uuid', abbr: 'i', help: 'Plugin UUID.', mandatory: true)
      ..addOption('assets', abbr: 'a', defaultsTo: 'assets', help: 'Path to assets directory.')
      ..addOption(
        'mode',
        abbr: 'm',
        defaultsTo: 'debug',
        allowed: ['debug', 'profile'],
        help: 'Build mode. Debug (default) enables hot reload via attach.',
      )
      ..addFlag('unlink', abbr: 'u', negatable: false, help: 'Unlink the plugin before building.');
  }

  @override
  String get name => 'run';

  @override
  String get description => 'Build, link, restart, and attach to the plugin for development.';

  @override
  Future<void> run() async {
    final uuid = argResults!['uuid'] as String;
    final assetsDir = argResults!['assets'] as String;
    final mode = argResults!['mode'] as String;

    if (argResults!.flag('unlink')) {
      step('Unlinking $uuid...');
      Process.runSync('streamdeck', ['unlink', uuid]);
    }

    // Delete stale VM service file before building.
    findVmServiceFile()?.deleteSync();

    await runner!.run(['build', '-i', uuid, '-a', assetsDir, '-m', mode]);

    // Wait for VM service URL written by the plugin.
    step('Waiting for VM service...');
    String? vmUrl;
    for (var i = 0; i < 30; i++) {
      sleep(const Duration(seconds: 1));
      final vmFile = findVmServiceFile();
      if (vmFile != null) {
        vmUrl = vmFile.readAsStringSync().trim();
        if (vmUrl.isNotEmpty) break;
        vmUrl = null;
      }
    }

    // Tail logs concurrently with attach.
    final logFile = findLogFile();
    Process? tail;
    if (logFile != null) {
      step('Tailing ${logFile.path}...');
      tail = await Process.start('tail', ['-n', '+1', '-f', logFile.path]);
      tail.stdout.listen(stdout.add);
    }

    Process? attach;
    if (vmUrl != null && mode != 'release') {
      step('Attaching to $vmUrl');
      attach = await Process.start('flutter', ['attach', '-d', 'macos', '--debug-uri=$vmUrl']);
      stdin.listen(attach.stdin.add);
      attach.stdout.listen((data) {
        stdout.add(data);
        if (data.isNotEmpty && data.last != 10) stdout.writeln();
      });
      attach.stderr.listen((data) {
        stderr.add(data);
        if (data.isNotEmpty && data.last != 10) stderr.writeln();
      });
      await attach.exitCode;
    }

    if (tail != null) await tail.exitCode;
  }
}

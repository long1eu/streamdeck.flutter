import 'dart:io';

import 'package:flutter/material.dart';
import 'package:streamdeck_simulator/src/control_server.dart';
import 'package:streamdeck_simulator/src/deck_view.dart';
import 'package:streamdeck_simulator/src/plugin_bundle.dart';
import 'package:streamdeck_simulator/src/simulator.dart';

const _defaultControlPort = 47800;
const _usage = 'Usage: streamdeck_simulator --plugin <path to .sdPlugin> [--control-port <port>]';

Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  final plugin = _option(args, '--plugin');
  final controlPort = int.tryParse(_option(args, '--control-port') ?? '$_defaultControlPort');
  if (plugin == null || controlPort == null) {
    stderr.writeln(_usage);
    exit(64);
  }

  final Simulator simulator;
  final ControlServer control;
  try {
    simulator = Simulator(PluginBundle(plugin));
    await simulator.start();
    control = ControlServer(simulator);
    await control.start(controlPort);
  } on Exception catch (error) {
    stderr.writeln('Could not start the simulator: $error');
    exit(1);
  }
  stdout.writeln('Control API: http://127.0.0.1:${control.port}/state');

  runApp(
    MaterialApp(
      title: 'Stream Deck Simulator',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: DeckView(simulator: simulator),
    ),
  );
}

String? _option(List<String> args, String name) {
  final index = args.indexOf(name);
  return index >= 0 && index + 1 < args.length ? args[index + 1] : null;
}

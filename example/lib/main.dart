import 'dart:io';

import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/actions.dart';
import 'package:streamdeck_flutter_example/logger.dart';
import 'package:streamdeck_flutter_example/widgets/demo_animation_key.dart';
import 'package:streamdeck_flutter_example/widgets/tapper.dart';

final _log = Logger('main');

void main(List<String> args) {
  HeadlessFlutterBinding.ensureInitialized();
  initLogging();

  _log.info('SD plugin args (${args.length}): $args');

  if (args.isEmpty) {
    _log.severe('No args received, exiting.');
    exit(1);
  }

  late final PluginSetup setup;
  try {
    setup = PluginSetup.fromArgs(args);
  } on ArgumentError catch (e) {
    _log.severe('Failed to parse SD args: $e');
    exit(1);
  }

  final deviceId = StreamDeckLayout.sdPlusDeviceId(setup.info);
  _log.info('Starting StreamDeckPlugin');
  runApp(_ExampleApp(setup: setup, deviceId: deviceId));
}

class _ExampleApp extends StatelessWidget {
  const _ExampleApp({required this.setup, this.deviceId});

  final PluginSetup setup;
  final String? deviceId;

  static const _defaultColors = [
    Color(0xFFE53935),
    Color(0xFF8E24AA),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFB8C00),
    Color(0xFF00ACC1),
    Color(0xFF7CB342),
    Color(0xFFD81B60),
  ];

  static Color _colorFor(ActionContext ac) {
    final hex = ac.payload.settings['color'] as String?;
    if (hex != null && hex.length == 6) {
      final value = int.tryParse(hex, radix: 16);
      if (value != null) return Color(0xFF000000 | value);
    }
    return _defaultColors[ac.context.hashCode.abs() % _defaultColors.length];
  }

  Widget _buildDemo(BuildContext context, ActionContext ac) {
    final coords = ac.payload.coordinates;
    return StreamDeckKeypad(
      key: ValueKey('key_${ac.context}'),
      context: ac.context,
      column: coords.column,
      row: coords.row,
      continuous: true,
      child: Container(
        decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(10)),
        child: DemoAnimationKey(color: _colorFor(ac)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckPlugin(
      setup: setup,
      deviceId: deviceId,
      builder: {
        actionTapper: (context, action) => TapperAction(action: action),
        actionDemo: (context, action) => _buildDemo(context, action),
      },
    );
  }
}

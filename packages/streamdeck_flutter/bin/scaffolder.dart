/// Pure functions for scaffolding new Stream Deck actions.
///
/// Used by `bin/create.dart`. Not part of the main library barrel.
library;

import 'dart:convert';

/// Validates that [name] is valid snake_case: lowercase letters,
/// digits, and underscores, starting with a letter.
bool validateSnakeName(String name) {
  return RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(name);
}

/// Converts `my_counter` to `MyCounter`.
String snakeToPascal(String snake) {
  return snake.split('_').map((w) {
    if (w.isEmpty) return w;
    return w[0].toUpperCase() + w.substring(1);
  }).join();
}

/// Converts `my_counter` to `my-counter`.
String snakeToKebab(String snake) => snake.replaceAll('_', '-');

/// Converts `MyCounter` to `My Counter`.
String pascalToSpaced(String pascal) {
  return pascal
      .replaceAllMapped(RegExp(r'(?<=[a-z])([A-Z])'), (m) => ' ${m[1]}')
      .replaceAllMapped(RegExp(r'(?<=[A-Z])([A-Z][a-z])'), (m) => ' ${m[1]}');
}

/// Generates the action widget source file.
String generateWidgetSource({
  required String packageName,
  required String snakeName,
  required String pascalName,
  required bool hasKeypad,
  required bool hasEncoder,
}) {
  final buf = StringBuffer()
    ..writeln("import 'package:flutter/material.dart';")
    ..writeln("import 'package:streamdeck_flutter/streamdeck_flutter.dart';")
    ..writeln(
      "import 'package:$packageName/widgets/"
      "${snakeName}_settings.dart';",
    )
    ..writeln()
    ..writeln('class ${pascalName}Action extends StatefulWidget {')
    ..writeln('  const ${pascalName}Action({')
    ..writeln('    super.key,')
    ..writeln('    required this.action,')
    ..writeln('  });')
    ..writeln()
    ..writeln('  final ActionInfo action;')
    ..writeln()
    ..writeln('  @override')
    ..writeln(
      '  State<${pascalName}Action> createState() =>'
      ' _${pascalName}ActionState();',
    )
    ..writeln('}')
    ..writeln()
    ..writeln(
      'class _${pascalName}ActionState'
      ' extends State<${pascalName}Action> {',
    )
    ..writeln('  late ${pascalName}Settings _settings;')
    ..writeln('  bool _initialized = false;')
    ..writeln()
    ..writeln('  @override')
    ..writeln('  void didChangeDependencies() {')
    ..writeln('    super.didChangeDependencies();')
    ..writeln('    if (!_initialized) {')
    ..writeln('      _initialized = true;')
    ..writeln('      final action = StreamDeck.actionOf(context)!;')
    ..writeln('      _settings = ${pascalName}Settings.fromJson(')
    ..writeln('        action.payload.settings,')
    ..writeln('      );')
    ..writeln('    }')
    ..writeln('  }')
    ..writeln()
    ..writeln('  void _onSettings(Map<String, dynamic> json) {')
    ..writeln(
      '    setState(() => _settings = '
      '${pascalName}Settings.fromJson(json));',
    )
    ..writeln('  }')
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) {')
    ..writeln('    return StreamDeckAction(')
    ..writeln('      onSettings: _onSettings,')
    ..writeln('      onKeyDown: () {},');

  if (hasKeypad) {
    buf
      ..writeln('      keypadChild: Container(')
      ..writeln('        color: Colors.black,')
      ..writeln('        child: const Center(')
      ..writeln('          child: Text(')
      ..writeln("            '$pascalName',")
      ..writeln('            style: TextStyle(')
      ..writeln('              color: Colors.white,')
      ..writeln('              fontSize: 16,')
      ..writeln('            ),')
      ..writeln('          ),')
      ..writeln('        ),')
      ..writeln('      ),');
  }

  if (hasEncoder) {
    buf
      ..writeln('      encoderChild: Container(')
      ..writeln('        color: Colors.black,')
      ..writeln('        child: const Center(')
      ..writeln('          child: Text(')
      ..writeln("            '$pascalName',")
      ..writeln('            style: TextStyle(')
      ..writeln('              color: Colors.white,')
      ..writeln('              fontSize: 14,')
      ..writeln('            ),')
      ..writeln('          ),')
      ..writeln('        ),')
      ..writeln('      ),');
  }

  buf
    ..writeln('    );')
    ..writeln('  }')
    ..writeln('}')
    ..writeln();

  return buf.toString();
}

/// Generates the freezed settings class source file.
String generateSettingsSource({required String snakeName, required String pascalName}) {
  return '''
import 'package:freezed_annotation/freezed_annotation.dart';

part '${snakeName}_settings.freezed.dart';
part '${snakeName}_settings.g.dart';

@freezed
sealed class ${pascalName}Settings with _\$${pascalName}Settings {
  const factory ${pascalName}Settings({
    @Default(0) int count,
  }) = _${pascalName}Settings;

  factory ${pascalName}Settings.fromJson(
    Map<String, dynamic> json,
  ) => _\$${pascalName}SettingsFromJson(json);
}
''';
}

/// Generates the UUID constant line for actions.dart.
String generateUuidLine({required String pascalName, required String uuid}) {
  return "const action$pascalName = '$uuid';";
}

/// Generates a manifest.json action entry as a Map.
Map<String, dynamic> generateManifestEntry({
  required String pascalName,
  required String uuid,
  required bool hasKeypad,
  required bool hasEncoder,
  String assetsDir = 'assets',
}) {
  final controllers = <String>[if (hasKeypad) 'Keypad', if (hasEncoder) 'Encoder'];

  final entry = <String, dynamic>{
    'UUID': uuid,
    'Name': pascalToSpaced(pascalName),
    'Tooltip': 'A ${pascalToSpaced(pascalName)} action.',
    'Icon': '$assetsDir/imgs/action-icon',
    'Controllers': controllers,
  };

  if (hasEncoder) {
    entry['Encoder'] = {
      'layout': '$assetsDir/layouts/canvas.json',
      'TriggerDescription': {'Rotate': 'Rotate', 'Push': 'Press', 'Touch': 'Touch'},
    };
  }

  entry['States'] = [
    {'Image': '$assetsDir/imgs/action-icon'},
  ];

  return entry;
}

/// Inserts an action entry into manifest JSON and returns the
/// updated JSON string.
String insertManifestEntry(String manifestJson, Map<String, dynamic> entry) {
  final manifest = jsonDecode(manifestJson) as Map<String, dynamic>;
  final actions = manifest['Actions'] as List<dynamic>;
  actions.add(entry);
  return '${const JsonEncoder.withIndent('  ').convert(manifest)}\n';
}

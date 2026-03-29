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
      .replaceAllMapped(
        RegExp(r'(?<=[A-Z])([A-Z][a-z])'),
        (m) => ' ${m[1]}',
      );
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
    ..writeln('  StreamDeckActionController? _controller;')
    ..writeln('  late ${pascalName}Settings _settings;')
    ..writeln()
    ..writeln('  @override')
    ..writeln('  void initState() {')
    ..writeln('    super.initState();')
    ..writeln('    _settings = ${pascalName}Settings.fromJson(')
    ..writeln('      widget.action.payload.settings,')
    ..writeln('    );')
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
    ..writeln('      onCreated: (c) => _controller = c,')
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
String generateSettingsSource({
  required String snakeName,
  required String pascalName,
}) {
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
String generateUuidLine({
  required String pascalName,
  required String uuid,
}) {
  return "const action$pascalName = '$uuid';";
}

/// Generates a manifest.json action entry as a Map.
Map<String, dynamic> generateManifestEntry({
  required String pascalName,
  required String uuid,
  required bool hasKeypad,
  required bool hasEncoder,
}) {
  final controllers = <String>[
    if (hasKeypad) 'Keypad',
    if (hasEncoder) 'Encoder',
  ];

  final entry = <String, dynamic>{
    'UUID': uuid,
    'Name': pascalToSpaced(pascalName),
    'Tooltip': 'A ${pascalToSpaced(pascalName)} action.',
    'Icon': 'assets/imgs/action-icon',
    'Controllers': controllers,
  };

  if (hasEncoder) {
    entry['Encoder'] = {
      'layout': 'assets/layouts/canvas.json',
      'TriggerDescription': {
        'Rotate': 'Rotate',
        'Push': 'Press',
        'Touch': 'Touch',
      },
    };
  }

  entry['States'] = [
    {'Image': 'assets/imgs/action-icon'},
  ];

  return entry;
}

/// Extracts action UUIDs from manifest JSON.
Set<String> manifestUuids(String manifestJson) {
  final manifest = jsonDecode(manifestJson) as Map<String, dynamic>;
  final actions = manifest['Actions'] as List<dynamic>;
  return actions
      .cast<Map<String, dynamic>>()
      .map((a) => a['UUID'] as String)
      .toSet();
}

/// Extracts action UUIDs from an actions.dart source file.
///
/// Matches patterns like: `const actionFoo = 'some.uuid';`
Set<String> actionsFileUuids(String source) {
  return RegExp(r"const\s+\w+\s*=\s*'([^']+)';")
      .allMatches(source)
      .map((m) => m.group(1)!)
      .toSet();
}

/// Compares UUIDs between manifest.json and actions.dart.
///
/// Returns a record with sets of UUIDs only in manifest,
/// only in actions.dart, and in both.
({
  Set<String> onlyInManifest,
  Set<String> onlyInActions,
  Set<String> matched,
}) validateUuids(String manifestJson, String actionsSource) {
  final mUuids = manifestUuids(manifestJson);
  final aUuids = actionsFileUuids(actionsSource);
  return (
    onlyInManifest: mUuids.difference(aUuids),
    onlyInActions: aUuids.difference(mUuids),
    matched: mUuids.intersection(aUuids),
  );
}

/// Generates `actions.dart` source from manifest JSON.
///
/// Each action becomes a `ManifestAction` final variable.
/// Imports `ManifestAction` from the library package.
String generateActionsSource(
  String manifestJson, {
  required String libraryPackage,
}) {
  final manifest = jsonDecode(manifestJson) as Map<String, dynamic>;
  final pluginUuid = manifest['UUID'] as String;
  final actions = manifest['Actions'] as List<dynamic>;

  final buf = StringBuffer()
    ..writeln('// GENERATED from streamdeck/manifest.json — do not edit.')
    ..writeln()
    ..writeln("import 'package:$libraryPackage/streamdeck_flutter.dart';")
    ..writeln()
    ..writeln("export 'package:$libraryPackage/streamdeck_flutter.dart'"
        ' show ManifestAction;')
    ..writeln()
    ..writeln("const pluginUuid = '$pluginUuid';")
    ..writeln();

  for (final action in actions.cast<Map<String, dynamic>>()) {
    final uuid = action['UUID'] as String;
    final name = action['Name'] as String;
    final tooltip = action['Tooltip'] as String? ?? '';
    final icon = action['Icon'] as String? ?? '';
    final controllers =
        (action['Controllers'] as List<dynamic>?)?.cast<String>() ?? [];
    final piPath = action['PropertyInspectorPath'] as String?;

    final constName = _uuidToConstName(uuid, pluginUuid);

    buf
      ..writeln('final $constName = ManifestAction(')
      ..writeln("  uuid: '$uuid',")
      ..writeln("  name: '${_escape(name)}',")
      ..writeln("  tooltip: '${_escape(tooltip)}',")
      ..writeln("  icon: '${_escape(icon)}',")
      ..writeln(
        '  controllers: [${controllers.map((c) => "'$c'").join(', ')}],',
      );
    if (piPath != null) {
      buf.writeln("  propertyInspectorPath: '${_escape(piPath)}',");
    }
    buf
      ..writeln(');')
      ..writeln();
  }

  return buf.toString();
}

/// Derives a const name from a UUID by stripping the plugin prefix
/// and converting to camelCase. e.g.
/// `eu.long1.flutter.dial-driven` → `actionDialDriven`.
String _uuidToConstName(String uuid, String pluginUuid) {
  var suffix = uuid;
  if (uuid.startsWith('$pluginUuid.')) {
    suffix = uuid.substring(pluginUuid.length + 1);
  }
  final parts = suffix.split(RegExp(r'[-_.]'));
  final camel = parts.first +
      parts.skip(1).map((p) {
        if (p.isEmpty) return p;
        return p[0].toUpperCase() + p.substring(1);
      }).join();
  return 'action${camel[0].toUpperCase()}${camel.substring(1)}';
}

String _escape(String s) => s.replaceAll("'", r"\'");

/// Inserts an action entry into manifest JSON and returns the
/// updated JSON string.
String insertManifestEntry(
  String manifestJson,
  Map<String, dynamic> entry,
) {
  final manifest = jsonDecode(manifestJson) as Map<String, dynamic>;
  final actions = manifest['Actions'] as List<dynamic>;
  actions.add(entry);
  return const JsonEncoder.withIndent('  ').convert(manifest) + '\n';
}

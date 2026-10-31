import 'dart:convert';
import 'dart:io';

/// An action a plugin declares in its manifest.
class PluginAction {
  const PluginAction({required this.uuid, required this.name, required this.controllers});

  final String uuid;
  final String name;

  /// `Keypad` and/or `Encoder`. Elgato's default when the manifest leaves it out is `Keypad`.
  final List<String> controllers;

  bool fits(String controller) => controllers.contains(controller);

  Map<String, Object?> toJson() => {'uuid': uuid, 'name': name, 'controllers': controllers};
}

/// A built `.sdPlugin` directory.
class PluginBundle {
  PluginBundle(String path) : directory = Directory(path);

  final Directory directory;

  File get _manifestFile => File('${directory.path}/manifest.json');

  /// Reads `manifest.json` from disk. A plugin built with `streamdeck_flutter` rewrites it on
  /// startup, so read it again after the plugin registers.
  Map<String, dynamic> readManifest() {
    if (!_manifestFile.existsSync()) {
      throw FormatException('No manifest.json in ${directory.path}. Is this a .sdPlugin directory?');
    }
    final decoded = jsonDecode(_manifestFile.readAsStringSync());
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('${_manifestFile.path} is not a JSON object.');
    }
    return decoded;
  }

  String get uuid => readManifest()['UUID'] as String? ?? 'unknown';

  String get name => readManifest()['Name'] as String? ?? uuid;

  String get version => readManifest()['Version'] as String? ?? '0.0.0.0';

  /// The executable the Stream Deck app would launch on macOS.
  File get binary {
    final manifest = readManifest();
    final codePath = manifest['CodePathMac'] as String? ?? manifest['CodePath'] as String?;
    if (codePath == null) {
      throw FormatException('${_manifestFile.path} has neither CodePathMac nor CodePath.');
    }
    return File('${directory.path}/$codePath');
  }

  List<PluginAction> get actions {
    final actions = readManifest()['Actions'] as List<dynamic>? ?? const [];
    return [
      for (final action in actions.cast<Map<String, dynamic>>())
        PluginAction(
          uuid: action['UUID'] as String,
          name: action['Name'] as String? ?? action['UUID'] as String,
          controllers: (action['Controllers'] as List<dynamic>?)?.cast<String>() ?? const ['Keypad'],
        ),
    ];
  }
}

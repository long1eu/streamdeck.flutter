import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

RegistrationParameters _registration() => RegistrationParameters.fromArgs([
  '-port',
  '1',
  '-pluginUUID',
  'com.example',
  '-registerEvent',
  'reg',
  '-info',
  '{"application":{"font":"Arial","language":"en","platform":"mac","platformVersion":"14.0","version":"6.9"},'
      '"colors":{},"devicePixelRatio":1,"devices":[],"plugin":{"uuid":"com.example","version":"1.0"}}',
]);

Manifest _manifest(List<ManifestAction> actions) => Manifest(
  uuid: 'com.example',
  name: 'Test',
  description: 'desc',
  icon: 'icon',
  version: '1.0.0.0',
  codePath: 'x',
  actions: actions,
  os: const [ManifestOS(platform: 'mac', minimumVersion: '10.15')],
  software: const ManifestSoftware(minimumVersion: '6.9'),
);

ManifestAction _action(String id, {WidgetBuilder? builder}) => ManifestAction(
  id: id,
  name: id,
  states: const [ManifestState(image: 'x')],
  builder: builder ?? (context) => const SizedBox.shrink(),
);

void main() {
  group('ManifestAction.builder', () {
    test('is retained on the instance', () {
      expect(_action('counter').builder, isNotNull);
    });

    test('is excluded from JSON', () {
      final json = _action('counter').toJson();
      expect(json.containsKey('build'), isFalse);
      expect(json.containsKey('Build'), isFalse);
      expect(json['UUID'], 'counter');
      expect(json['Name'], 'counter');
    });

    test('Manifest serializes the action list without build', () {
      // Mirrors how the plugin writes manifest.json: toJson() leaves nested
      // freezed objects in place, jsonEncode finishes the conversion.
      final json = jsonDecode(jsonEncode(_manifest([_action('a'), _action('b')]).toJson())) as Map<String, dynamic>;
      final actions = json['Actions'] as List;
      expect(actions, hasLength(2));
      expect((actions.first as Map<String, dynamic>).containsKey('build'), isFalse);
      expect((actions.first as Map<String, dynamic>)['UUID'], 'a');
    });
  });

  group('StreamDeckPlugin validation', () {
    test('throws on duplicate action IDs', () {
      expect(
        () => StreamDeckPlugin(client: Client(_registration()), manifest: _manifest([_action('dup'), _action('dup')])),
        throwsA(isA<FlutterError>().having((e) => e.message, 'message', contains('Duplicate action IDs'))),
      );
    });

    test('throws when an action has no builder', () {
      final noBuilder = ManifestAction(
        id: 'x',
        name: 'x',
        states: const [ManifestState(image: 'x')],
      );
      expect(
        () => StreamDeckPlugin(client: Client(_registration()), manifest: _manifest([noBuilder])),
        throwsA(isA<FlutterError>().having((e) => e.message, 'message', contains('missing a builder'))),
      );
    });
  });
}

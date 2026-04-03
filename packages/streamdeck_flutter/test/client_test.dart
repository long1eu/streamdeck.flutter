import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

void main() {
  group('PluginSetup.fromArgs', () {
    test('parses valid args', () {
      final setup = ConnectionInfo.fromArgs([
        '-port',
        '28196',
        '-pluginUUID',
        'com.example.flutter',
        '-registerEvent',
        'registerPlugin',
        '-info',
        '{"application":{"font":"Arial","language":"en","platform":"mac","platformVersion":"14.0","version":"6.9"},"colors":{},"devicePixelRatio":1,"devices":[],"plugin":{"uuid":"com.example.flutter","version":"1.0"}}',
      ]);

      expect(setup.port, 28196);
      expect(setup.uuid, 'com.example.flutter');
      expect(setup.registerEvent, 'registerPlugin');
      expect(setup.info.application.language, 'en');
      expect(setup.info.plugin.uuid, 'com.example.flutter');
    });

    test('throws on missing args', () {
      expect(() => ConnectionInfo.fromArgs(['-port', '8080']), throwsA(isA<ArgumentError>()));
    });

    test('throws on trailing flag without value', () {
      expect(
        () => ConnectionInfo.fromArgs(['-port']),
        throwsA(isA<ArgumentError>().having((e) => e.message, 'message', contains('-port'))),
      );
    });

    test('throws on malformed port', () {
      expect(
        () => ConnectionInfo.fromArgs([
          '-port',
          'abc',
          '-pluginUUID',
          'id',
          '-registerEvent',
          'reg',
          '-info',
          '{"application":{"font":"","language":"en","platform":"mac","platformVersion":"","version":""},"colors":{},"devicePixelRatio":1,"devices":[],"plugin":{"uuid":"","version":""}}',
        ]),
        throwsA(isA<FormatException>()),
      );
    });
  });

  Map<String, dynamic> roundTripJson(Map<String, dynamic> map) => jsonDecode(jsonEncode(map)) as Map<String, dynamic>;

  group('ActionInfo', () {
    test('parses keypad action from JSON', () {
      final json = roundTripJson({
        'action': 'com.example.action',
        'context': 'ctx1',
        'device': 'dev1',
        'payload': {
          'coordinates': {'column': 2, 'row': 1},
          'settings': {'color': 'FF0000'},
          'isInMultiAction': false,
          'controller': 'Keypad',
        },
      });

      final ac = ActionInfo.fromJson(json);
      expect(ac.action, 'com.example.action');
      expect(ac.context, 'ctx1');
      expect(ac.device, 'dev1');
      expect(ac.payload.controller, ActionType.keypad);
      expect(ac.payload.coordinates.column, 2);
      expect(ac.payload.coordinates.row, 1);
      expect(ac.payload.settings['color'], 'FF0000');
    });

    test('parses encoder type', () {
      final json = roundTripJson({
        'action': 'com.example.encoder',
        'context': 'ctx2',
        'device': 'dev1',
        'payload': {
          'coordinates': {'column': 0, 'row': 0},
          'settings': {},
          'isInMultiAction': false,
          'controller': 'Encoder',
        },
      });

      final ac = ActionInfo.fromJson(json);
      expect(ac.payload.controller, ActionType.encoder);
    });

    test('copyWith updates settings via payload', () {
      final ac = ActionInfo(
        action: 'com.example.action',
        context: 'ctx1',
        device: 'dev1',
        payload: ContextPayload(
          settings: {'key': 'old'},
          coordinates: Coordinates(column: 0, row: 0),
          controller: ActionType.keypad,
        ),
      );

      final updated = ac.copyWith.payload(settings: {'key': 'new'});
      expect(updated.payload.settings, {'key': 'new'});
      expect(updated.context, 'ctx1');
      expect(updated.payload.controller, ActionType.keypad);
    });
  });
}

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_remote_display/flutter_remote_display.dart';

void main() {
  group('StreamDeckClient.fromArgs', () {
    test('parses valid args', () {
      final client = StreamDeckClient.fromArgs([
        '-port',
        '28196',
        '-pluginUUID',
        'eu.long1.flutter',
        '-registerEvent',
        'registerPlugin',
        '-info',
        '{"application":{"language":"en"}}',
      ]);

      expect(client.port, 28196);
      expect(client.pluginUUID, 'eu.long1.flutter');
      expect(client.registerEvent, 'registerPlugin');
      expect(client.info, {'application': {'language': 'en'}});
    });

    test('throws on missing args', () {
      expect(
        () => StreamDeckClient.fromArgs(['-port', '8080']),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('throws on trailing flag without value', () {
      expect(
        () => StreamDeckClient.fromArgs(['-port']),
        throwsA(isA<ArgumentError>().having(
          (e) => e.message,
          'message',
          contains('-port'),
        )),
      );
    });

    test('throws on malformed port', () {
      expect(
        () => StreamDeckClient.fromArgs([
          '-port',
          'abc',
          '-pluginUUID',
          'id',
          '-registerEvent',
          'reg',
          '-info',
          '{}',
        ]),
        throwsA(isA<FormatException>()),
      );
    });
  });

  // Helper to simulate real JSON (nested maps get proper types).
  Map<String, dynamic> roundTripJson(Map<String, dynamic> map) =>
      jsonDecode(jsonEncode(map)) as Map<String, dynamic>;

  group('ActionContext.fromJson', () {
    test('parses willAppear event', () {
      final json = roundTripJson({
        'event': 'willAppear',
        'action': 'com.example.action',
        'context': 'ctx1',
        'device': 'dev1',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': 2, 'row': 1},
          'settings': {'color': 'FF0000'},
        },
      });

      final ac = ActionContext.fromJson(json);
      expect(ac.action, 'com.example.action');
      expect(ac.context, 'ctx1');
      expect(ac.device, 'dev1');
      expect(ac.payload.type, ActionType.keypad);
      expect(ac.payload.coordinates.column, 2);
      expect(ac.payload.coordinates.row, 1);
      expect(ac.payload.settings['color'], 'FF0000');
    });

    test('parses encoder controller type', () {
      final json = roundTripJson({
        'event': 'willAppear',
        'action': 'com.example.encoder',
        'context': 'ctx2',
        'device': 'dev1',
        'payload': {
          'controller': 'Encoder',
          'coordinates': {'column': 0, 'row': 0},
          'settings': {},
        },
      });

      final ac = ActionContext.fromJson(json);
      expect(ac.payload.type, ActionType.encoder);
    });

    test('defaults to keypad when controller is missing', () {
      final json = roundTripJson({
        'event': 'willAppear',
        'action': 'com.example.action',
        'context': 'ctx3',
        'device': 'dev1',
        'payload': {
          'coordinates': {'column': 0, 'row': 0},
          'settings': {},
        },
      });

      final ac = ActionContext.fromJson(json);
      expect(ac.payload.type, ActionType.keypad);
    });

    test('copyWith updates payload settings', () {
      final json = roundTripJson({
        'event': 'willAppear',
        'action': 'com.example.action',
        'context': 'ctx1',
        'device': 'dev1',
        'payload': {
          'controller': 'Keypad',
          'coordinates': {'column': 0, 'row': 0},
          'settings': {'key': 'old'},
        },
      });

      final ac = ActionContext.fromJson(json);
      final updated = ac.copyWith.payload(
        settings: {'key': 'new'},
      );
      expect(updated.payload.settings, {'key': 'new'});
      expect(updated.context, 'ctx1');
      expect(updated.payload.type, ActionType.keypad);
    });
  });
}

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

  /*
  group('ControllerType', () {
    test('fromString parses keypad', () {
      expect(
        ControllerType.fromString('Keypad'),
        ControllerType.keypad,
      );
      expect(
        ControllerType.fromString('keypad'),
        ControllerType.keypad,
      );
    });

    test('fromString parses encoder', () {
      expect(
        ControllerType.fromString('Encoder'),
        ControllerType.encoder,
      );
      expect(
        ControllerType.fromString('encoder'),
        ControllerType.encoder,
      );
    });

    test('fromString throws on unknown', () {
      expect(
        () => ControllerType.fromString('unknown'),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('ActionContext', () {
    test('isKeypad returns true for keypad controller', () {
      final ac = ActionContext(
        contextId: 'ctx1',
        action: 'action1',
        controller: ControllerType.keypad,
        column: 0,
        row: 0,
      );
      expect(ac.isKeypad, isTrue);
      expect(ac.isEncoder, isFalse);
    });

    test('isEncoder returns true for encoder controller', () {
      final ac = ActionContext(
        contextId: 'ctx2',
        action: 'action2',
        controller: ControllerType.encoder,
        column: 1,
        row: 0,
      );
      expect(ac.isKeypad, isFalse);
      expect(ac.isEncoder, isTrue);
    });

    test('copyWith updates settings', () {
      final ac = ActionContext(
        contextId: 'ctx1',
        action: 'action1',
        controller: ControllerType.keypad,
        column: 0,
        row: 0,
        settings: {'key': 'old'},
      );
      final updated = ac.copyWith(settings: {'key': 'new'});
      expect(updated.settings, {'key': 'new'});
      expect(updated.contextId, 'ctx1');
      expect(updated.controller, ControllerType.keypad);
    });

    test('copyWith preserves settings when not provided', () {
      final ac = ActionContext(
        contextId: 'ctx1',
        action: 'action1',
        controller: ActionType.keypad,
        column: 0,
        row: 0,
        settings: {'key': 'value'},
      );
      final updated = ac.copyWith();
      expect(updated.settings, {'key': 'value'});
    });
  });*/
}

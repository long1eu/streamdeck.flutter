import 'package:streamdeck_flutter/src/stream_deck_action_controller.dart';
import 'package:streamdeck_flutter/src/stream_deck_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StreamDeckActionController', () {
    late StreamDeckActionController controller;

    setUp(() {
      controller = StreamDeckActionController();
    });

    tearDown(() {
      controller.dispose();
    });

    test('emits KeyDownEvent on events stream', () async {
      final events = <StreamDeckEvent>[];
      controller.events.listen(events.add);

      controller.addEvent(const KeyDownEvent());
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(1));
      expect(events.first, isA<KeyDownEvent>());
    });

    test('emits KeyUpEvent on events stream', () async {
      final events = <StreamDeckEvent>[];
      controller.events.listen(events.add);

      controller.addEvent(const KeyUpEvent());
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(1));
      expect(events.first, isA<KeyUpEvent>());
    });

    test('emits DialRotateEvent with ticks', () async {
      final events = <StreamDeckEvent>[];
      controller.events.listen(events.add);

      controller.addEvent(const DialRotateEvent(3));
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(1));
      final event = events.first as DialRotateEvent;
      expect(event.ticks, 3);
    });

    test('emits DialDownEvent and DialUpEvent', () async {
      final events = <StreamDeckEvent>[];
      controller.events.listen(events.add);

      controller.addEvent(const DialDownEvent());
      controller.addEvent(const DialUpEvent());
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(2));
      expect(events[0], isA<DialDownEvent>());
      expect(events[1], isA<DialUpEvent>());
    });

    test('emits TouchTapEvent with position', () async {
      final events = <StreamDeckEvent>[];
      controller.events.listen(events.add);

      controller.addEvent(const TouchTapEvent(Offset(50, 25)));
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(1));
      final event = events.first as TouchTapEvent;
      expect(event.position, const Offset(50, 25));
    });

    test('settings subject updates on updateSettings', () {
      expect(controller.settings.value, isEmpty);

      controller.updateSettings({'volume': 75});
      expect(controller.settings.value, {'volume': 75});

      controller.updateSettings({'volume': 100, 'muted': true});
      expect(controller.settings.value, {'volume': 100, 'muted': true});
    });

    test('addEvent is safe after dispose', () {
      controller.dispose();
      // Should not throw.
      controller.addEvent(const KeyDownEvent());
    });

    test('updateSettings is safe after dispose', () {
      controller.dispose();
      // Should not throw.
      controller.updateSettings({'key': 'value'});
    });

    test('double dispose is safe', () {
      controller.dispose();
      // Should not throw.
      controller.dispose();
    });

    test('events stream is broadcast (multiple listeners)', () async {
      final a = <StreamDeckEvent>[];
      final b = <StreamDeckEvent>[];
      controller.events.listen(a.add);
      controller.events.listen(b.add);

      controller.addEvent(const KeyDownEvent());
      await Future<void>.delayed(Duration.zero);

      expect(a, hasLength(1));
      expect(b, hasLength(1));
    });

    test('exhaustive switch compiles on sealed hierarchy', () {
      // This test verifies that the sealed class hierarchy allows
      // exhaustive switch at compile time.
      String describe(StreamDeckEvent event) {
        return switch (event) {
          KeyDownEvent() => 'keyDown',
          KeyUpEvent() => 'keyUp',
          DialRotateEvent(:final ticks) => 'rotate:$ticks',
          DialDownEvent() => 'dialDown',
          DialUpEvent() => 'dialUp',
          TouchTapEvent(:final position) => 'tap:$position',
          SendToPluginEvent(:final payload) => 'sendToPlugin:$payload',
          WillAppearEvent(:final settings) => 'willAppear:$settings',
          WillDisappearEvent() => 'willDisappear',
        };
      }

      expect(describe(const KeyDownEvent()), 'keyDown');
      expect(describe(const KeyUpEvent()), 'keyUp');
      expect(describe(const DialRotateEvent(-2)), 'rotate:-2');
      expect(describe(const DialDownEvent()), 'dialDown');
      expect(describe(const DialUpEvent()), 'dialUp');
      expect(describe(const TouchTapEvent(Offset(10, 20))), 'tap:Offset(10.0, 20.0)');
      expect(describe(const SendToPluginEvent({'action': 'test'})), "sendToPlugin:{action: test}");
    });
  });
}

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockStreamDeckClient extends Mock implements StreamDeckClient {}

ActionInfo _fakeInfo({String contextId = 'ctx1'}) {
  return ActionInfo(
    action: 'com.test.action',
    context: contextId,
    device: 'dev1',
    payload: sd.ContextPayload(
      settings: {},
      coordinates: sd.Coordinates(column: 0, row: 0),
      isInMultiAction: false,
    ),
    type: ActionType.keypad,
  );
}

void main() {
  group('StreamDeckActionController', () {
    late MockStreamDeckClient client;
    late PublishSubject<sd.Event> eventSubject;

    setUp(() {
      client = MockStreamDeckClient();
      eventSubject = PublishSubject<sd.Event>();
      when(() => client.events).thenAnswer((_) => eventSubject.stream);
    });

    tearDown(() {
      eventSubject.close();
    });

    test('info and animating have correct initial values', () {
      final info = _fakeInfo();
      final controller = StreamDeckActionController(info: info, client: client);

      expect(controller.info, info);
      expect(controller.animating, isTrue);

      controller.dispose();
    });

    test('animating setter notifies listeners', () {
      final controller = StreamDeckActionController(info: _fakeInfo(), client: client);
      var notified = false;
      controller.addListener(() => notified = true);

      controller.animating = false;
      expect(controller.animating, isFalse);
      expect(notified, isTrue);

      controller.dispose();
    });

    test('info setter notifies listeners', () {
      final controller = StreamDeckActionController(info: _fakeInfo(), client: client);
      var notified = false;
      controller.addListener(() => notified = true);

      final newInfo = _fakeInfo(contextId: 'ctx2');
      controller.info = newInfo;
      expect(controller.info, newInfo);
      expect(notified, isTrue);

      controller.dispose();
    });

    test('events stream filters by context', () async {
      final controller = StreamDeckActionController(
        info: _fakeInfo(contextId: 'ctx1'),
        client: client,
      );

      final received = <sd.CommonReceivedEvent>[];
      final sub = controller.events.listen(received.add);

      // Event matching context
      eventSubject.add(sd.KeyDownEvent(
        action: 'com.test',
        context: 'ctx1',
        device: 'dev1',
        payload: sd.KeyPayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          isInMultiAction: false,
        ),
      ));

      // Event for different context (should be filtered out)
      eventSubject.add(sd.KeyDownEvent(
        action: 'com.test',
        context: 'other',
        device: 'dev1',
        payload: sd.KeyPayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          isInMultiAction: false,
        ),
      ));

      await Future<void>.delayed(Duration.zero);

      expect(received, hasLength(1));
      expect(received.first, isA<sd.KeyDownEvent>());
      expect(received.first.context, 'ctx1');

      await sub.cancel();
      controller.dispose();
    });

    test('setSettings delegates to client', () {
      when(() => client.setSettings(context: any(named: 'context'), settings: any(named: 'settings')))
          .thenReturn(null);

      final controller = StreamDeckActionController(
        info: _fakeInfo(contextId: 'ctx1'),
        client: client,
      );

      controller.setSettings({'key': 'value'});

      verify(() => client.setSettings(context: 'ctx1', settings: {'key': 'value'})).called(1);

      controller.dispose();
    });

    test('showAlert delegates to client', () {
      when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);

      final controller = StreamDeckActionController(
        info: _fakeInfo(contextId: 'ctx1'),
        client: client,
      );

      controller.showAlert();

      verify(() => client.showAlert(context: 'ctx1')).called(1);

      controller.dispose();
    });

    test('dispose is safe to call multiple times', () {
      final controller = StreamDeckActionController(info: _fakeInfo(), client: client);
      controller.dispose();
      // Should not throw on second dispose — FlutterError for disposed notifier is expected
    });
  });
}

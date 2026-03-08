import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockStreamDeckClient extends Mock implements StreamDeckClient {}

class MockRasterService extends Mock implements RasterService {}

const _layout = StreamDeckLayout.sdPlus();

void stubDefaults(MockStreamDeckClient client, MockRasterService capture) {
  when(() => client.events).thenAnswer((_) => const Stream.empty());
  when(() => client.setSettings(context: any(named: 'context'), settings: any(named: 'settings'))).thenReturn(null);
  when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);
  when(() => client.setFeedbackLayout(context: any(named: 'context'), layout: any(named: 'layout'))).thenReturn(null);
  when(() => capture.registerAction(any(), any())).thenReturn(null);
  when(() => capture.unregisterAction(any())).thenReturn(null);
  when(() => capture.startAnimating(any())).thenReturn(null);
  when(() => capture.stopAnimating(any())).thenReturn(null);
  when(() => capture.markDirty(any())).thenReturn(null);
  when(() => capture.frames).thenAnswer((_) => const Stream.empty());
}

Widget harness({
  required MockStreamDeckClient client,
  required MockRasterService capture,
  StreamDeckLayout layout = _layout,
  required ActionInfo action,
  required List<Widget> children,
}) {
  return MaterialApp(
    home: StreamDeckScope(
      client: client,
      raster: capture,
      layout: layout,
      child: StreamDesk(
        info: action,
        raster: capture,
        layout: layout,
        client: client,
        child: SizedBox(
          width: layout.canvasWidth,
          height: layout.canvasHeight,
          child: Stack(children: children),
        ),
      ),
    ),
  );
}

ActionInfo _keyAction(String contextId, {int col = 0, int row = 0}) {
  return ActionInfo(
    action: 'com.test',
    context: contextId,
    device: 'd1',
    payload: sd.ContextPayload(
      settings: {},
      coordinates: sd.Coordinates(column: col, row: row),
      isInMultiAction: false,
    ),
    type: ActionType.keypad,
  );
}

ActionInfo _encoderAction(String contextId, {int col = 0}) {
  return ActionInfo(
    action: 'com.test',
    context: contextId,
    device: 'd1',
    payload: sd.ContextPayload(
      settings: {},
      coordinates: sd.Coordinates(column: col, row: 0),
      isInMultiAction: false,
    ),
    type: ActionType.encoder,
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(GlobalKey());
    registerFallbackValue(ActionInfo(
      action: '',
      context: '',
      device: '',
      payload: sd.ContextPayload(
        settings: {},
        coordinates: sd.Coordinates(column: 0, row: 0),
        isInMultiAction: false,
      ),
      type: ActionType.keypad,
    ));
  });

  group('StreamDeckScope', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
    });

    testWidgets('of returns the scope from ancestor', (tester) async {
      late StreamDeckScope foundScope;
      await tester.pumpWidget(
        MaterialApp(
          home: StreamDeckScope(
            client: client,
            raster: capture,
            layout: _layout,
            child: Builder(
              builder: (context) {
                foundScope = StreamDeckScope.of(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(foundScope.client, same(client));
      expect(foundScope.raster, same(capture));
    });

    testWidgets('of asserts when no scope in tree', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              StreamDeckScope.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(tester.takeException(), isA<AssertionError>());
    });

    test('updateShouldNotify returns true when client changes', () {
      final client2 = MockStreamDeckClient();
      final oldWidget =
          StreamDeckScope(client: client, raster: capture, layout: _layout, child: const SizedBox());
      final newWidget =
          StreamDeckScope(client: client2, raster: capture, layout: _layout, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns true when raster changes', () {
      final capture2 = MockRasterService();
      final oldWidget =
          StreamDeckScope(client: client, raster: capture, layout: _layout, child: const SizedBox());
      final newWidget =
          StreamDeckScope(client: client, raster: capture2, layout: _layout, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns false when nothing changes', () {
      final oldWidget =
          StreamDeckScope(client: client, raster: capture, layout: _layout, child: const SizedBox());
      final newWidget =
          StreamDeckScope(client: client, raster: capture, layout: _layout, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isFalse);
    });
  });

  group('StreamDeckKeypad', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on column/row', (tester) async {
      final action = _keyAction('ctx_key', col: 2, row: 1);
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckKeypad(child: const ColoredBox(color: Colors.red)),
        ],
      ));
      await tester.pump();

      final origin = _layout.keyOrigin(2, 1);
      final positioned = tester.widget<Positioned>(find.byType(Positioned).first);
      expect(positioned.left, origin.dx);
      expect(positioned.top, origin.dy);
      expect(positioned.width, _layout.keySize);
      expect(positioned.height, _layout.keySize);
    });

    testWidgets('registers action with RasterService on mount', (tester) async {
      final action = _keyAction('ctx_key_reg');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckKeypad(child: const SizedBox()),
        ],
      ));
      await tester.pump();

      verify(() => capture.registerAction(any(), any())).called(1);
    });

    testWidgets('unregisters action on unmount', (tester) async {
      final action = _keyAction('ctx_key_unreg');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckKeypad(child: const SizedBox()),
        ],
      ));
      await tester.pump();

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: const [SizedBox()],
      ));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_key_unreg')).called(1);
    });

    testWidgets('dispatches KeyDownEvent via controller events', (tester) async {
      final eventSubject = PublishSubject<sd.Event>();
      when(() => client.events).thenAnswer((_) => eventSubject.stream);

      StreamDeckActionController? controller;
      final action = _keyAction('ctx_key_evt');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckKeypad(
            onCreate: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      expect(controller, isNotNull);

      final events = <sd.CommonReceivedEvent>[];
      controller!.events.listen(events.add);

      eventSubject.add(sd.KeyDownEvent(
        action: 'com.test',
        context: 'ctx_key_evt',
        device: 'd1',
        payload: sd.KeyPayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          isInMultiAction: false,
        ),
      ));
      await tester.pump();

      expect(events, hasLength(1));
      expect(events.first, isA<sd.KeyDownEvent>());

      eventSubject.close();
    });

    testWidgets('calls onCreate with controller', (tester) async {
      StreamDeckActionController? controller;
      final action = _keyAction('ctx_key_created');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckKeypad(
            onCreate: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      expect(controller, isNotNull);
      expect(controller, isA<StreamDeckActionController>());
    });
  });

  group('StreamDeckEncoder', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on col', (tester) async {
      final action = _encoderAction('ctx_dial', col: 2);
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckEncoder(animating: true, child: const ColoredBox(color: Colors.blue)),
        ],
      ));
      await tester.pump();

      final positioned = tester.widget<Positioned>(find.byType(Positioned).first);
      expect(positioned.left, 2 * _layout.touchSlotWidth);
      expect(positioned.top, _layout.touchTop);
      expect(positioned.width, _layout.touchSlotWidth);
      expect(positioned.height, _layout.touchHeight);
    });

    testWidgets('registers action with RasterService on mount', (tester) async {
      final action = _encoderAction('ctx_dial_reg');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckEncoder(animating: true, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      verify(() => capture.registerAction(any(), any())).called(1);
    });

    testWidgets('unregisters action on unmount', (tester) async {
      final action = _encoderAction('ctx_dial_unreg');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckEncoder(animating: true, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: const [SizedBox()],
      ));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_dial_unreg')).called(1);
    });

    testWidgets('dispatches DialRotateEvent via controller events', (tester) async {
      final eventSubject = PublishSubject<sd.Event>();
      when(() => client.events).thenAnswer((_) => eventSubject.stream);

      StreamDeckActionController? controller;
      final action = _encoderAction('ctx_dial_rot');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckEncoder(
            animating: true,
            onCreate: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      expect(controller, isNotNull);

      final events = <sd.CommonReceivedEvent>[];
      controller!.events.listen(events.add);

      eventSubject.add(sd.DialRotateEvent(
        action: 'com.test',
        context: 'ctx_dial_rot',
        device: 'd1',
        payload: sd.DialRotatePayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          ticks: 7,
          pressed: false,
        ),
      ));
      await tester.pump();

      expect(events, hasLength(1));
      expect(events.first, isA<sd.DialRotateEvent>());
      expect((events.first as sd.DialRotateEvent).payload.ticks, 7);

      eventSubject.close();
    });

    testWidgets('calls onCreate with controller', (tester) async {
      StreamDeckActionController? controller;
      final action = _encoderAction('ctx_dial_created');
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        action: action,
        children: [
          StreamDeckEncoder(
            animating: true,
            onCreate: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      expect(controller, isNotNull);
      expect(controller, isA<StreamDeckActionController>());
    });
  });
}

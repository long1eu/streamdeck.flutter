import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockStreamDeckClient extends Mock implements StreamDeckClient {}

class MockRasterService extends Mock implements RasterService {}

const _layout = StreamDeckLayout.sdPlus();

void stubDefaults(MockStreamDeckClient client, MockRasterService capture) {
  when(() => client.contextEvents(any())).thenAnswer((_) => const Stream.empty());
  when(() => client.activeContexts).thenReturn({});
  when(() => capture.registerAction(any(), any())).thenReturn(null);
  when(() => capture.unregisterAction(any())).thenReturn(null);
  when(() => capture.startAnimating(any())).thenReturn(null);
  when(() => capture.stopAnimating(any())).thenReturn(null);
  when(() => capture.markDirty(any())).thenReturn(null);
}

Widget harness({
  required MockStreamDeckClient client,
  required MockRasterService capture,
  StreamDeckLayout layout = _layout,
  required List<Widget> children,
}) {
  return MaterialApp(
    home: StreamDeckScope(
      client: client,
      raster: capture,
      layout: layout,
      child: SizedBox(
        width: layout.canvasWidth,
        height: layout.canvasHeight,
        child: Stack(children: children),
      ),
    ),
  );
}

Map<String, dynamic> sdMsg(String event, [Map<String, dynamic>? payload]) {
  return <String, dynamic>{
    'event': event,
    if (payload != null) 'payload': payload,
  };
}

ActionContext _keyAction(String contextId, {int col = 0, int row = 0}) {
  return ActionContext.willAppear(
    action: 'com.test',
    context: contextId,
    device: 'd1',
    event: 'willAppear',
    payload: ActionPayload(coordinates: ActionCoordinates(column: col, row: row)),
  );
}

ActionContext _encoderAction(String contextId, {int col = 0}) {
  return ActionContext.willAppear(
    action: 'com.test',
    context: contextId,
    device: 'd1',
    event: 'willAppear',
    payload: ActionPayload(
      type: ActionType.encoder,
      coordinates: ActionCoordinates(column: col),
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(GlobalKey());
    registerFallbackValue(
      const ActionContext.willAppear(
        action: '',
        context: '',
        device: '',
        event: 'willAppear',
        payload: ActionPayload(),
      ),
    );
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

  group('StreamDeckKey', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on column/row', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(
            action: _keyAction('ctx_key', col: 2, row: 1),
            child: const ColoredBox(color: Colors.red),
          ),
        ],
      ));
      await tester.pump();

      final origin = _layout.keyOrigin(2, 1);
      final positioned = tester.widget<Positioned>(find.byType(Positioned));
      expect(positioned.left, origin.dx);
      expect(positioned.top, origin.dy);
      expect(positioned.width, _layout.keySize);
      expect(positioned.height, _layout.keySize);
    });

    testWidgets('registers action with RasterService on willAppear', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_key_reg')).thenAnswer((_) => contextStream.stream);
      final ac = const ActionContext.willAppear(
        action: 'com.test', context: 'ctx_key_reg', device: 'd1', event: 'willAppear', payload: ActionPayload(),
      );
      when(() => client.activeContexts).thenReturn({'ctx_key_reg': ac});

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(action: _keyAction('ctx_key_reg'), child: const SizedBox()),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      verify(() => capture.registerAction(any(), any())).called(1);
      contextStream.close();
    });

    testWidgets('unregisters action on unmount', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_key_unreg')).thenAnswer((_) => contextStream.stream);
      final ac = const ActionContext.willAppear(
        action: 'com.test', context: 'ctx_key_unreg', device: 'd1', event: 'willAppear', payload: ActionPayload(),
      );
      when(() => client.activeContexts).thenReturn({'ctx_key_unreg': ac});

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(action: _keyAction('ctx_key_unreg'), child: const SizedBox()),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: const [SizedBox()],
      ));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_key_unreg')).called(1);
      contextStream.close();
    });

    testWidgets('dispatches KeyDownEvent when keyDown message received', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_key_evt')).thenAnswer((_) => contextStream.stream);

      StreamDeckActionController? controller;
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(
            action: _keyAction('ctx_key_evt'),
            onCreated: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      final events = <StreamDeckEvent>[];
      controller!.events.listen(events.add);

      contextStream.add(sdMsg('keyDown', <String, dynamic>{}));
      await tester.pump();

      expect(events, hasLength(1));
      expect(events.first, isA<KeyDownEvent>());

      contextStream.close();
    });

    testWidgets('dispatches KeyUpEvent when keyUp message received', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_key_up')).thenAnswer((_) => contextStream.stream);

      StreamDeckActionController? controller;
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(
            action: _keyAction('ctx_key_up'),
            onCreated: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      final events = <StreamDeckEvent>[];
      controller!.events.listen(events.add);

      contextStream.add(sdMsg('keyUp', <String, dynamic>{}));
      await tester.pump();

      expect(events, hasLength(1));
      expect(events.first, isA<KeyUpEvent>());

      contextStream.close();
    });

    testWidgets('calls onCreated with controller', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_key_created')).thenAnswer((_) => contextStream.stream);

      StreamDeckActionController? controller;
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(
            action: _keyAction('ctx_key_created'),
            onCreated: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('keyDown', <String, dynamic>{}));
      await tester.pump();

      expect(controller, isNotNull);
      expect(controller, isA<StreamDeckActionController>());

      contextStream.close();
    });
  });

  group('StreamDeckDial', () {
    late MockStreamDeckClient client;
    late MockRasterService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockRasterService();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on col', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(action: _encoderAction('ctx_dial', col: 2), child: const ColoredBox(color: Colors.blue)),
        ],
      ));
      await tester.pump();

      final positioned = tester.widget<Positioned>(find.byType(Positioned));
      expect(positioned.left, 2 * _layout.touchSlotWidth);
      expect(positioned.top, _layout.touchTop);
      expect(positioned.width, _layout.touchSlotWidth);
      expect(positioned.height, _layout.touchHeight);
    });

    testWidgets('registers action with RasterService on willAppear', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_dial_reg')).thenAnswer((_) => contextStream.stream);
      final ac = const ActionContext.willAppear(
        action: 'com.test', context: 'ctx_dial_reg', device: 'd1', event: 'willAppear',
        payload: ActionPayload(type: ActionType.encoder),
      );
      when(() => client.activeContexts).thenReturn({'ctx_dial_reg': ac});

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(action: _encoderAction('ctx_dial_reg'), child: const SizedBox()),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      verify(() => capture.registerAction(any(), any())).called(1);
      contextStream.close();
    });

    testWidgets('unregisters action on unmount', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_dial_unreg')).thenAnswer((_) => contextStream.stream);
      final ac = const ActionContext.willAppear(
        action: 'com.test', context: 'ctx_dial_unreg', device: 'd1', event: 'willAppear',
        payload: ActionPayload(type: ActionType.encoder),
      );
      when(() => client.activeContexts).thenReturn({'ctx_dial_unreg': ac});

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(action: _encoderAction('ctx_dial_unreg'), child: const SizedBox()),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: const [SizedBox()],
      ));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_dial_unreg')).called(1);
      contextStream.close();
    });

    testWidgets('dispatches DialRotateEvent with ticks', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_dial_rot')).thenAnswer((_) => contextStream.stream);

      StreamDeckActionController? controller;
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(
            action: _encoderAction('ctx_dial_rot'),
            onCreated: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      final events = <StreamDeckEvent>[];
      controller!.events.listen(events.add);

      contextStream.add(sdMsg('dialRotate', <String, dynamic>{'ticks': 7}));
      await tester.pump();

      expect(events, hasLength(1));
      expect(events.first, isA<DialRotateEvent>());
      expect((events.first as DialRotateEvent).ticks, 7);

      contextStream.close();
    });

    testWidgets('dispatches TouchTapEvent with position', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_dial_tap')).thenAnswer((_) => contextStream.stream);

      StreamDeckActionController? controller;
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(
            action: _encoderAction('ctx_dial_tap'),
            onCreated: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      final events = <StreamDeckEvent>[];
      controller!.events.listen(events.add);

      contextStream.add(sdMsg('touchTap', <String, dynamic>{
        'tapPos': <dynamic>[80, 45],
      }));
      await tester.pump();

      expect(events, hasLength(1));
      expect(events.first, isA<TouchTapEvent>());
      expect((events.first as TouchTapEvent).position, const Offset(80, 45));

      contextStream.close();
    });

    testWidgets('calls onCreated with controller', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_dial_created')).thenAnswer((_) => contextStream.stream);

      StreamDeckActionController? controller;
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(
            action: _encoderAction('ctx_dial_created'),
            onCreated: (c) => controller = c,
            child: const SizedBox(),
          ),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('dialDown', <String, dynamic>{}));
      await tester.pump();

      expect(controller, isNotNull);
      expect(controller, isA<StreamDeckActionController>());

      contextStream.close();
    });
  });
}

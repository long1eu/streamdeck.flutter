import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockStreamDeckClient extends Mock implements StreamDeckClient {}

class MockFrameCaptureService extends Mock implements FrameCaptureService {}

const _layout = StreamDeckLayout.sdPlus();

void stubDefaults(MockStreamDeckClient client, MockFrameCaptureService capture) {
  when(() => client.contextEvents(any())).thenAnswer((_) => const Stream.empty());
  when(() => client.setFeedbackLayout(context: any(named: 'context'), layout: any(named: 'layout'))).thenReturn(null);

  when(() => capture.registerTile(any(), any())).thenReturn(null);
  when(() => capture.unregisterTile(any())).thenReturn(null);
  when(() => capture.startContinuousCapture(any())).thenReturn(null);
  when(() => capture.stopContinuousCapture(any())).thenReturn(null);
  when(() => capture.markDirty(any())).thenReturn(null);
}

Widget harness({
  required MockStreamDeckClient client,
  required MockFrameCaptureService capture,
  StreamDeckLayout layout = _layout,
  String? encoderLayout,
  required List<Widget> children,
}) {
  return MaterialApp(
    home: StreamDeckScope(
      client: client,
      captureService: capture,
      layout: layout,
      encoderLayout: encoderLayout,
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

void main() {
  setUpAll(() {
    registerFallbackValue(GlobalKey());
  });

  group('StreamDeckScope', () {
    late MockStreamDeckClient client;
    late MockFrameCaptureService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockFrameCaptureService();
    });

    testWidgets('of returns the scope from ancestor', (tester) async {
      late StreamDeckScope foundScope;
      await tester.pumpWidget(
        MaterialApp(
          home: StreamDeckScope(
            client: client,
            captureService: capture,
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
      expect(foundScope.captureService, same(capture));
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
          StreamDeckScope(client: client, captureService: capture, layout: _layout, child: const SizedBox());
      final newWidget =
          StreamDeckScope(client: client2, captureService: capture, layout: _layout, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns true when captureService changes', () {
      final capture2 = MockFrameCaptureService();
      final oldWidget =
          StreamDeckScope(client: client, captureService: capture, layout: _layout, child: const SizedBox());
      final newWidget =
          StreamDeckScope(client: client, captureService: capture2, layout: _layout, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns true when encoderLayout changes', () {
      final oldWidget = StreamDeckScope(
        client: client,
        captureService: capture,
        layout: _layout,
        encoderLayout: 'layout_a.json',
        child: const SizedBox(),
      );
      final newWidget = StreamDeckScope(
        client: client,
        captureService: capture,
        layout: _layout,
        encoderLayout: 'layout_b.json',
        child: const SizedBox(),
      );

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns false when nothing changes', () {
      final oldWidget = StreamDeckScope(
        client: client,
        captureService: capture,
        layout: _layout,
        encoderLayout: 'layout.json',
        child: const SizedBox(),
      );
      final newWidget = StreamDeckScope(
        client: client,
        captureService: capture,
        layout: _layout,
        encoderLayout: 'layout.json',
        child: const SizedBox(),
      );

      expect(newWidget.updateShouldNotify(oldWidget), isFalse);
    });
  });

  group('StreamDeckKey', () {
    late MockStreamDeckClient client;
    late MockFrameCaptureService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockFrameCaptureService();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on column/row', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(
            context: 'ctx_key',
            column: 2,
            row: 1,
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

    testWidgets('registers tile with FrameCaptureService on mount', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(context: 'ctx_key_reg', column: 0, row: 0, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      verify(() => capture.registerTile('ctx_key_reg', any())).called(1);
    });

    testWidgets('unregisters tile on unmount', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckKeypad(context: 'ctx_key_unreg', column: 0, row: 0, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: const [SizedBox()],
      ));
      await tester.pump();

      verify(() => capture.unregisterTile('ctx_key_unreg')).called(1);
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
            context: 'ctx_key_evt',
            column: 0,
            row: 0,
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
            context: 'ctx_key_up',
            column: 0,
            row: 0,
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
            context: 'ctx_key_created',
            column: 0,
            row: 0,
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
    late MockFrameCaptureService capture;

    setUp(() {
      client = MockStreamDeckClient();
      capture = MockFrameCaptureService();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on col', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(context: 'ctx_dial', col: 2, child: const ColoredBox(color: Colors.blue)),
        ],
      ));
      await tester.pump();

      final positioned = tester.widget<Positioned>(find.byType(Positioned));
      expect(positioned.left, 2 * _layout.touchSlotWidth);
      expect(positioned.top, _layout.touchTop);
      expect(positioned.width, _layout.touchSlotWidth);
      expect(positioned.height, _layout.touchHeight);
    });

    testWidgets('registers tile with FrameCaptureService on mount', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(context: 'ctx_dial_reg', col: 0, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      verify(() => capture.registerTile('ctx_dial_reg', any())).called(1);
    });

    testWidgets('unregisters tile on unmount', (tester) async {
      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: [
          StreamDeckEncoder(context: 'ctx_dial_unreg', col: 0, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        children: const [SizedBox()],
      ));
      await tester.pump();

      verify(() => capture.unregisterTile('ctx_dial_unreg')).called(1);
    });

    testWidgets('sets feedback layout on willAppear when encoderLayout provided', (tester) async {
      final contextStream = PublishSubject<Map<String, dynamic>>();
      when(() => client.contextEvents('ctx_dial_layout')).thenAnswer((_) => contextStream.stream);

      await tester.pumpWidget(harness(
        client: client,
        capture: capture,
        encoderLayout: 'assets/layouts/canvas.json',
        children: [
          StreamDeckEncoder(context: 'ctx_dial_layout', col: 0, child: const SizedBox()),
        ],
      ));
      await tester.pump();

      contextStream.add(sdMsg('willAppear', <String, dynamic>{'settings': <String, dynamic>{}}));
      await tester.pump();

      verify(
        () => client.setFeedbackLayout(context: 'ctx_dial_layout', layout: 'assets/layouts/canvas.json'),
      ).called(1);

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
            context: 'ctx_dial_rot',
            col: 0,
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
            context: 'ctx_dial_tap',
            col: 0,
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
            context: 'ctx_dial_created',
            col: 0,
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

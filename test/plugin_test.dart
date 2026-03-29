import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockClient extends Mock implements Client {}

class MockRaster extends Mock implements Raster {}

const _layout = StreamDeckLayout.sdPlus();

void stubDefaults(MockClient client, MockRaster capture) {
  when(() => client.events).thenAnswer((_) => const Stream.empty());
  when(() => client.eventsFor(any())).thenAnswer((_) => const Stream.empty());
  when(
    () => client.setSettings(
      context: any(named: 'context'),
      settings: any(named: 'settings'),
    ),
  ).thenReturn(null);
  when(() => client.showAlert(context: any(named: 'context'))).thenReturn(null);
  when(
    () => client.setFeedbackLayout(
      context: any(named: 'context'),
      layout: any(named: 'layout'),
    ),
  ).thenReturn(null);
  when(() => capture.registerAction(any(), any())).thenReturn(null);
  when(() => capture.unregisterAction(any())).thenReturn(null);
  when(() => capture.startAnimating(any())).thenReturn(null);
  when(() => capture.stopAnimating(any())).thenReturn(null);
  when(() => capture.markDirty(any())).thenReturn(null);
  when(() => capture.frames).thenAnswer((_) => const Stream.empty());
}

Widget harness({
  required MockClient client,
  required MockRaster capture,
  StreamDeckLayout layout = _layout,
  required ActionInfo action,
  required List<Widget> children,
}) {
  return MaterialApp(
    home: StreamDeck(
      client: client,
      raster: capture,
      layout: layout,
      child: StreamDeck(
        action: action,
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
    registerFallbackValue(
      ActionInfo(
        action: '',
        context: '',
        device: '',
        payload: sd.ContextPayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          isInMultiAction: false,
        ),
        type: ActionType.keypad,
      ),
    );
  });

  group('StreamDesk', () {
    late MockClient client;
    late MockRaster capture;

    setUp(() {
      client = MockClient();
      capture = MockRaster();
    });

    testWidgets('of returns the scope from ancestor', (tester) async {
      late StreamDeck foundScope;
      await tester.pumpWidget(
        MaterialApp(
          home: StreamDeck(
            client: client,
            raster: capture,
            layout: _layout,
            child: Builder(
              builder: (context) {
                foundScope = StreamDeck.of(context);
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
              StreamDeck.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(tester.takeException(), isA<AssertionError>());
    });

    test('updateShouldNotify returns true when action changes', () {
      final action = _keyAction('ctx1');
      final oldWidget = StreamDeck(client: client, raster: capture, layout: _layout, child: const SizedBox());
      final newWidget = StreamDeck(
        client: client,
        raster: capture,
        layout: _layout,
        action: action,
        child: const SizedBox(),
      );

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns true when layout changes', () {
      const layout2 = StreamDeckLayout(
        keyCols: 5,
        keyRows: 3,
        keySize: 100,
        keyMarginLeft: 10,
        keyMarginTop: 10,
        keyGapH: 50,
        keyGapV: 50,
        encoderCols: 0,
        touchSlotWidth: 0,
        touchHeight: 0,
        touchTop: 0,
        canvasWidth: 500,
        canvasHeight: 300,
      );
      final oldWidget = StreamDeck(client: client, raster: capture, layout: _layout, child: const SizedBox());
      final newWidget = StreamDeck(client: client, raster: capture, layout: layout2, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isTrue);
    });

    test('updateShouldNotify returns false when nothing changes', () {
      final oldWidget = StreamDeck(client: client, raster: capture, layout: _layout, child: const SizedBox());
      final newWidget = StreamDeck(client: client, raster: capture, layout: _layout, child: const SizedBox());

      expect(newWidget.updateShouldNotify(oldWidget), isFalse);
    });
  });

  group('StreamDeckKeypad', () {
    late MockClient client;
    late MockRaster capture;

    setUp(() {
      client = MockClient();
      capture = MockRaster();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on column/row', (tester) async {
      final action = _keyAction('ctx_key', col: 2, row: 1);
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Keypad(child: const ColoredBox(color: Colors.red))],
        ),
      );
      await tester.pump();

      final origin = _layout.keyOrigin(2, 1);
      final positioned = tester.widget<Positioned>(find.byType(Positioned).first);
      expect(positioned.left, origin.dx);
      expect(positioned.top, origin.dy);
      expect(positioned.width, _layout.keySize);
      expect(positioned.height, _layout.keySize);
    });

    testWidgets('registers action with Raster on mount', (tester) async {
      final action = _keyAction('ctx_key_reg');
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Keypad(child: const SizedBox())],
        ),
      );
      await tester.pump();

      verify(() => capture.registerAction(any(), any())).called(1);
    });

    testWidgets('unregisters action on unmount', (tester) async {
      final action = _keyAction('ctx_key_unreg');
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Keypad(child: const SizedBox())],
        ),
      );
      await tester.pump();

      await tester.pumpWidget(harness(client: client, capture: capture, action: action, children: const [SizedBox()]));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_key_unreg')).called(1);
    });
  });

  group('StreamDeckEncoder', () {
    late MockClient client;
    late MockRaster capture;

    setUp(() {
      client = MockClient();
      capture = MockRaster();
      stubDefaults(client, capture);
    });

    testWidgets('positions itself correctly based on col', (tester) async {
      final action = _encoderAction('ctx_dial', col: 2);
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Dial(animating: true, child: const ColoredBox(color: Colors.blue))],
        ),
      );
      await tester.pump();

      final positioned = tester.widget<Positioned>(find.byType(Positioned).first);
      expect(positioned.left, 2 * _layout.touchSlotWidth);
      expect(positioned.top, _layout.touchTop);
      expect(positioned.width, _layout.touchSlotWidth);
      expect(positioned.height, _layout.touchHeight);
    });

    testWidgets('registers action with Raster on mount', (tester) async {
      final action = _encoderAction('ctx_dial_reg');
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Dial(animating: true, child: const SizedBox())],
        ),
      );
      await tester.pump();

      verify(() => capture.registerAction(any(), any())).called(1);
    });

    testWidgets('unregisters action on unmount', (tester) async {
      final action = _encoderAction('ctx_dial_unreg');
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Dial(animating: true, child: const SizedBox())],
        ),
      );
      await tester.pump();

      await tester.pumpWidget(harness(client: client, capture: capture, action: action, children: const [SizedBox()]));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_dial_unreg')).called(1);
    });
  });
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockClient extends Mock implements Client {}

class MockRaster extends Mock implements Raster {}

const _layout = Layout.sdPlus();

void stubDefaults(MockClient client, MockRaster capture) {
  when(() => client.scoped(any())).thenReturn(client);
  when(() => client.events).thenAnswer((_) => const Stream.empty());
  when(() => client.eventsFor(any())).thenAnswer((_) => const Stream.empty());
  when(
    () => client.setSettings(
      context: any(named: 'context'),
      settings: any(named: 'settings'),
    ),
  ).thenReturn(null);
  when(() => client.showAlert(any())).thenReturn(null);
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
  Layout layout = _layout,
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
          width: layout.packedWidth,
          height: layout.packedHeight,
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
    payload: ContextPayload(
      coordinates: Coordinates(column: col, row: row),
      controller: .keypad,
    ),
  );
}

ActionInfo _encoderAction(String contextId, {int col = 0}) {
  return ActionInfo(
    action: 'com.test',
    context: contextId,
    device: 'd1',
    payload: ContextPayload(
      coordinates: Coordinates(column: col, row: 0),
      controller: .encoder,
    ),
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
        payload: ContextPayload(coordinates: Coordinates(column: 0, row: 0)),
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
      const layout2 = Layout(keyCols: 5, keyRows: 3, keySize: 100);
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

      final positioned = tester.widget<Positioned>(find.byType(Positioned).first);
      // left = keyMarginLeft + col * (keySize + keyGap)
      expect(positioned.left, _layout.keyMarginLeft + 2 * (_layout.keySize + _layout.keyGap));
      // top = keyMarginTop + row * (keySize + keyGap)
      expect(positioned.top, _layout.keyMarginTop + 1 * (_layout.keySize + _layout.keyGap));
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
      // left = keyMarginLeft + col * touchSlotWidth
      expect(positioned.left, _layout.keyMarginLeft + 2 * _layout.touchSlotWidth);
      // top = keyMarginTop + rows*keySize + (rows-1)*keyGap + keyGap
      final keysHeight =
          _layout.keyMarginTop +
          _layout.keyRows * _layout.keySize +
          (_layout.keyRows - 1) * _layout.keyGap +
          _layout.keyGap;
      expect(positioned.top, keysHeight);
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

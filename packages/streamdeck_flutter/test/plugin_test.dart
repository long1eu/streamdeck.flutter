import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockClient extends Mock implements Client {}

class MockActionClient extends Mock implements ActionClient {}

class MockRaster extends Mock implements Raster {}

final _layout = Layout.sdPlus();

void stubDefaults(MockClient client, MockRaster capture) {
  final actionClient = MockActionClient();
  when(() => client.forAction(any())).thenReturn(actionClient);
  when(() => client.events).thenAnswer((_) => const Stream.empty());
  when(() => client.eventsFor(any())).thenAnswer((_) => const Stream.empty());
  when(() => actionClient.events).thenAnswer((_) => client.events.whereType<ActionEvent>());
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
  Layout? layout,
  required ActionInfo action,
  required List<Widget> children,
}) {
  final l = layout ?? _layout;
  return MaterialApp(
    home: StreamDeck(
      client: client,
      raster: capture,
      layout: l,
      child: StreamDeck(
        action: action,
        raster: capture,
        layout: l,
        client: client,
        child: SizedBox(
          width: l.width,
          height: l.height,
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
    payload: ActionPayload(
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
    payload: ActionPayload(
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
        payload: ActionPayload(coordinates: Coordinates(column: 0, row: 0)),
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
      final layout2 = Layout(columns: 5, rows: 3, keyWidth: 100, keyHeight: 100);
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

    testWidgets('renders without error', (tester) async {
      final action = _keyAction('ctx_key', col: 2, row: 1);
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Keypad(builder: (_) => const ColoredBox(color: Colors.red))],
        ),
      );
      await tester.pump();

      expect(find.byType(Keypad), findsOneWidget);
    });

    testWidgets('registers action with Raster on mount', (tester) async {
      final action = _keyAction('ctx_key_reg');
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Keypad(builder: (_) => const SizedBox())],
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
          children: [Keypad(builder: (_) => const SizedBox())],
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
          children: [Dial(animating: true, builder: (_) => const ColoredBox(color: Colors.blue))],
        ),
      );
      await tester.pump();

      expect(find.byType(Dial), findsOneWidget);
    });

    testWidgets('registers action with Raster on mount', (tester) async {
      final action = _encoderAction('ctx_dial_reg');
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: action,
          children: [Dial(animating: true, builder: (_) => const SizedBox())],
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
          children: [Dial(animating: true, builder: (_) => const SizedBox())],
        ),
      );
      await tester.pump();

      await tester.pumpWidget(harness(client: client, capture: capture, action: action, children: const [SizedBox()]));
      await tester.pump();

      verify(() => capture.unregisterAction('ctx_dial_unreg')).called(1);
    });
  });

  group('Capture scheduling', () {
    late MockClient client;
    late MockRaster capture;

    setUp(() {
      client = MockClient();
      capture = MockRaster();
      stubDefaults(client, capture);
    });

    Future<void> pumpKeypad(WidgetTester tester, {required bool animating, WidgetBuilder? builder}) async {
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: _keyAction('ctx'),
          children: [Keypad(animating: animating, builder: builder ?? (_) => const SizedBox())],
        ),
      );
      await tester.pump();
    }

    testWidgets('a keypad tile is not captured continuously by default', (tester) async {
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: _keyAction('ctx'),
          children: [Keypad(builder: (_) => const SizedBox())],
        ),
      );
      await tester.pump();

      verifyNever(() => capture.startAnimating(any()));
    });

    testWidgets('a dial tile is not captured continuously by default', (tester) async {
      await tester.pumpWidget(
        harness(
          client: client,
          capture: capture,
          action: _encoderAction('ctx'),
          children: [Dial(builder: (_) => const SizedBox())],
        ),
      );
      await tester.pump();

      verifyNever(() => capture.startAnimating(any()));
    });

    testWidgets('animating: true captures continuously', (tester) async {
      await pumpKeypad(tester, animating: true);

      verify(() => capture.startAnimating('ctx')).called(1);
    });

    testWidgets('turning animating off stops continuous capture', (tester) async {
      await pumpKeypad(tester, animating: true);

      await pumpKeypad(tester, animating: false);

      verify(() => capture.stopAnimating('ctx')).called(1);
    });

    testWidgets('turning animating on starts continuous capture', (tester) async {
      await pumpKeypad(tester, animating: false);
      verifyNever(() => capture.startAnimating(any()));

      await pumpKeypad(tester, animating: true);

      verify(() => capture.startAnimating('ctx')).called(1);
    });

    testWidgets('a repaint marks a non-animating tile dirty', (tester) async {
      final color = ValueNotifier<Color>(Colors.red);
      addTearDown(color.dispose);
      await pumpKeypad(
        tester,
        animating: false,
        builder: (_) => ValueListenableBuilder<Color>(
          valueListenable: color,
          builder: (_, value, _) => ColoredBox(color: value),
        ),
      );
      clearInteractions(capture);

      color.value = Colors.blue;
      await tester.pump();

      verify(() => capture.markDirty('ctx')).called(1);
    });

    testWidgets('an idle frame does not mark a non-animating tile dirty', (tester) async {
      await pumpKeypad(tester, animating: false);
      clearInteractions(capture);

      await tester.pump();
      await tester.pump();

      verifyNever(() => capture.markDirty(any()));
    });
  });
}

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class MockClient extends Mock implements Client {}

class MockRaster extends Mock implements Raster {}

const _layout = StreamDeckLayout.sdPlus();

void _stubDefaults(MockClient client, MockRaster raster) {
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
  when(() => raster.registerAction(any(), any())).thenReturn(null);
  when(() => raster.unregisterAction(any())).thenReturn(null);
  when(() => raster.startAnimating(any())).thenReturn(null);
  when(() => raster.stopAnimating(any())).thenReturn(null);
  when(() => raster.markDirty(any())).thenReturn(null);
  when(() => raster.frames).thenAnswer((_) => const Stream.empty());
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

Widget _harness({
  required MockClient client,
  required MockRaster raster,
  required ActionInfo action,
  required Widget child,
}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: StreamDeck(
      client: client,
      raster: raster,
      layout: _layout,
      child: StreamDeck(
        action: action,
        raster: raster,
        layout: _layout,
        client: client,
        child: SizedBox(
          width: _layout.canvasWidth,
          height: _layout.canvasHeight,
          child: Stack(children: [child]),
        ),
      ),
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
        payload: sd.ContextPayload(
          settings: {},
          coordinates: sd.Coordinates(column: 0, row: 0),
          isInMultiAction: false,
        ),
        type: ActionType.keypad,
      ),
    );
  });

  group('Tap injection', () {
    late MockClient client;
    late MockRaster raster;
    late PublishSubject<sd.Event> eventSubject;

    setUp(() {
      client = MockClient();
      raster = MockRaster();
      eventSubject = PublishSubject<sd.Event>();
      _stubDefaults(client, raster);
      when(() => client.events).thenAnswer((_) => eventSubject.stream);
      when(() => client.eventsFor(any())).thenAnswer(
        (inv) => eventSubject.stream.whereType<sd.CommonReceivedEvent>().where(
          (e) => e.context == inv.positionalArguments[0],
        ),
      );
    });

    tearDown(() => eventSubject.close());

    testWidgets('KeyDownEvent triggers GestureDetector onTap', (tester) async {
      var tapped = false;
      final action = _keyAction('ctx_tap', col: 0, row: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Keypad(
            child: GestureDetector(
              onTap: () => tapped = true,
              child: const ColoredBox(color: Colors.red),
            ),
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.KeyDownEvent(
          action: 'com.test',
          context: 'ctx_tap',
          device: 'd1',
          payload: sd.KeyPayload(settings: {}, coordinates: sd.Coordinates(column: 0, row: 0), isInMultiAction: false),
        ),
      );
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('TouchTapEvent triggers GestureDetector onTap', (tester) async {
      var tapped = false;
      final action = _encoderAction('ctx_touch', col: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Dial(
            animating: false,
            child: GestureDetector(
              onTap: () => tapped = true,
              child: const ColoredBox(color: Colors.blue),
            ),
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.TouchTapEvent(
          action: 'com.test',
          context: 'ctx_touch',
          device: 'd1',
          payload: sd.TouchTapPayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            tapPos: [100, 50],
            hold: false,
          ),
        ),
      );
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('DialPressEvent triggers GestureDetector onTap', (tester) async {
      var tapped = false;
      final action = _encoderAction('ctx_dial_tap', col: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Dial(
            animating: false,
            child: GestureDetector(
              onTap: () => tapped = true,
              child: const ColoredBox(color: Colors.green),
            ),
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.DialPressEvent(
          action: 'com.test',
          context: 'ctx_dial_tap',
          device: 'd1',
          payload: sd.DialPressPayload(settings: {}, coordinates: sd.Coordinates(column: 0, row: 0), pressed: true),
        ),
      );
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('multiple KeyDownEvents increment tap count', (tester) async {
      var tapCount = 0;
      final action = _keyAction('ctx_multi', col: 0, row: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Keypad(
            child: GestureDetector(
              onTap: () => tapCount++,
              child: const ColoredBox(color: Colors.red),
            ),
          ),
        ),
      );
      await tester.pump();

      for (var i = 0; i < 3; i++) {
        eventSubject.add(
          sd.KeyDownEvent(
            action: 'com.test',
            context: 'ctx_multi',
            device: 'd1',
            payload: sd.KeyPayload(
              settings: {},
              coordinates: sd.Coordinates(column: 0, row: 0),
              isInMultiAction: false,
            ),
          ),
        );
        await tester.pump();
      }

      expect(tapCount, 3);
    });
  });

  group('Scroll injection', () {
    late MockClient client;
    late MockRaster raster;
    late PublishSubject<sd.Event> eventSubject;

    setUp(() {
      client = MockClient();
      raster = MockRaster();
      eventSubject = PublishSubject<sd.Event>();
      _stubDefaults(client, raster);
      when(() => client.events).thenAnswer((_) => eventSubject.stream);
      when(() => client.eventsFor(any())).thenAnswer(
        (inv) => eventSubject.stream.whereType<sd.CommonReceivedEvent>().where(
          (e) => e.context == inv.positionalArguments[0],
        ),
      );
    });

    tearDown(() => eventSubject.close());

    testWidgets('DialRotateEvent triggers Listener onPointerSignal', (tester) async {
      PointerScrollEvent? receivedScroll;
      final action = _encoderAction('ctx_scroll', col: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Dial(
            animating: false,
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent) {
                  receivedScroll = event;
                }
              },
              child: const ColoredBox(color: Colors.purple),
            ),
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'com.test',
          context: 'ctx_scroll',
          device: 'd1',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: 3,
            pressed: false,
          ),
        ),
      );
      await tester.pump();

      expect(receivedScroll, isNotNull);
      expect(receivedScroll!.scrollDelta.dy, 60.0);
    });

    testWidgets('negative ticks scroll upward', (tester) async {
      PointerScrollEvent? receivedScroll;
      final action = _encoderAction('ctx_scroll_neg', col: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Dial(
            animating: false,
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent) {
                  receivedScroll = event;
                }
              },
              child: const ColoredBox(color: Colors.purple),
            ),
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'com.test',
          context: 'ctx_scroll_neg',
          device: 'd1',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: -2,
            pressed: false,
          ),
        ),
      );
      await tester.pump();

      expect(receivedScroll, isNotNull);
      expect(receivedScroll!.scrollDelta.dy, -40.0);
    });

    testWidgets('multiple DialRotateEvents accumulate scroll', (tester) async {
      final scrollDeltas = <double>[];
      final action = _encoderAction('ctx_multi_scroll', col: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Dial(
            animating: false,
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent) {
                  scrollDeltas.add(event.scrollDelta.dy);
                }
              },
              child: const ColoredBox(color: Colors.purple),
            ),
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'com.test',
          context: 'ctx_multi_scroll',
          device: 'd1',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: 2,
            pressed: false,
          ),
        ),
      );
      await tester.pump();

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'com.test',
          context: 'ctx_multi_scroll',
          device: 'd1',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: -1,
            pressed: false,
          ),
        ),
      );
      await tester.pump();

      expect(scrollDeltas, [40.0, -20.0]);
    });

    testWidgets('DialRotateEvent scrolls a ListView', (tester) async {
      final action = _encoderAction('ctx_listview', col: 0);
      final scrollController = ScrollController();

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Dial(
            animating: false,
            child: ListView.builder(
              controller: scrollController,
              itemCount: 50,
              itemExtent: 30,
              itemBuilder: (context, i) => Text('Item $i'),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(scrollController.offset, 0.0);

      eventSubject.add(
        sd.DialRotateEvent(
          action: 'com.test',
          context: 'ctx_listview',
          device: 'd1',
          payload: sd.DialRotatePayload(
            settings: {},
            coordinates: sd.Coordinates(column: 0, row: 0),
            ticks: 5,
            pressed: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(scrollController.offset, greaterThan(0.0));

      scrollController.dispose();
    });
  });

  group('No injection when boundary missing', () {
    late MockClient client;
    late MockRaster raster;
    late PublishSubject<sd.Event> eventSubject;

    setUp(() {
      client = MockClient();
      raster = MockRaster();
      eventSubject = PublishSubject<sd.Event>();
      _stubDefaults(client, raster);
      when(() => client.events).thenAnswer((_) => eventSubject.stream);
      when(() => client.eventsFor(any())).thenAnswer(
        (inv) => eventSubject.stream.whereType<sd.CommonReceivedEvent>().where(
          (e) => e.context == inv.positionalArguments[0],
        ),
      );
    });

    tearDown(() => eventSubject.close());

    testWidgets('tap does not crash when widget is unmounted', (tester) async {
      final action = _keyAction('ctx_unmount', col: 0, row: 0);

      await tester.pumpWidget(
        _harness(
          client: client,
          raster: raster,
          action: action,
          child: Keypad(child: const SizedBox()),
        ),
      );
      await tester.pump();

      // Unmount the widget
      await tester.pumpWidget(const SizedBox());
      await tester.pump();

      // Should not throw
      eventSubject.add(
        sd.KeyDownEvent(
          action: 'com.test',
          context: 'ctx_unmount',
          device: 'd1',
          payload: sd.KeyPayload(settings: {}, coordinates: sd.Coordinates(column: 0, row: 0), isInMultiAction: false),
        ),
      );
      await tester.pump();
    });
  });
}

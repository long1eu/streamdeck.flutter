import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/dial_driven_animation.dart';

import '../../test/helpers.dart';

const _action = 'com.example.flutter.dial-driven';
const _context = 'enc_0';
final _coordinates = Coordinates(column: 0, row: 0);

void main() {
  setUpAll(() {
    registerFallbackValue(GlobalKey());
    registerFallbackValue(fallbackActionInfo);
  });

  late PublishSubject<StreamDeckEvent> events;
  late MockClient client;
  late MockRaster raster;

  setUp(() {
    client = MockClient();
    raster = MockRaster();
    events = PublishSubject<StreamDeckEvent>();
    stubStreamDeckDefaults(client, raster);
    when(() => client.events).thenAnswer((_) => events.stream);
    when(() => client.eventsFor(any())).thenAnswer((_) => events.stream.whereType<ActionEvent>());
  });

  tearDown(() => events.close());

  CustomPainter painter(WidgetTester tester) {
    final paint = find.descendant(of: find.byType(DialDrivenAnimation), matching: find.byType(CustomPaint));
    return tester.widget<CustomPaint>(paint).painter!;
  }

  Future<void> pumpDial(WidgetTester tester) async {
    await tester.pumpWidget(
      streamDeckHarness(
        action: encoderActionInfo(actionUuid: _action, instanceId: _context),
        client: client,
        raster: raster,
        child: const DialDrivenAnimation(color: Colors.blue),
      ),
    );
    await tester.pump();
  }

  Future<void> send(WidgetTester tester, ActionEvent event) async {
    events.add(event);
    await tester.pump(); // delivers the event
    await tester.pump(); // builds its result
  }

  Future<void> rotate(WidgetTester tester, int ticks) => send(
    tester,
    DialRotateEvent(
      action: _action,
      context: _context,
      device: 'FAKE',
      payload: DialRotatePayload(settings: {}, coordinates: _coordinates, ticks: ticks, pressed: false),
    ),
  );

  Future<void> pressDial(WidgetTester tester) => send(
    tester,
    DialDownEvent(
      action: _action,
      context: _context,
      device: 'FAKE',
      payload: DialPressPayload(settings: {}, coordinates: _coordinates, pressed: true),
    ),
  );

  testWidgets('rotating the dial changes what it paints', (tester) async {
    await pumpDial(tester);
    final before = painter(tester);

    await rotate(tester, 1);

    expect(painter(tester).shouldRepaint(before), isTrue);
  });

  for (final ticks in [20, -20]) {
    testWidgets('a full turn of $ticks ticks returns to the start', (tester) async {
      await pumpDial(tester);
      final before = painter(tester);

      await rotate(tester, ticks ~/ 2);
      expect(painter(tester).shouldRepaint(before), isTrue, reason: 'half a turn should move it');

      await rotate(tester, ticks ~/ 2);
      expect(painter(tester).shouldRepaint(before), isFalse);
    });
  }

  testWidgets('pressing the dial starts and stops auto-play', (tester) async {
    await pumpDial(tester);

    await pressDial(tester);
    final playing = painter(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(painter(tester).shouldRepaint(playing), isTrue, reason: 'auto-play should move it');

    await pressDial(tester);
    final paused = painter(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(painter(tester).shouldRepaint(paused), isFalse, reason: 'a second press should stop it');
  });

  testWidgets('auto-play starts from where the dial was left', (tester) async {
    await pumpDial(tester);
    await rotate(tester, 10);
    final scrubbed = painter(tester);

    await pressDial(tester);
    await pressDial(tester);

    expect(painter(tester).shouldRepaint(scrubbed), isFalse);
  });

  testWidgets('a key press toggles auto-play', (tester) async {
    await tester.pumpWidget(
      streamDeckHarness(
        action: keypadActionInfo(actionUuid: _action, instanceId: _context),
        client: client,
        raster: raster,
        child: const DialDrivenAnimation(color: Colors.blue),
      ),
    );
    await tester.pump();

    await send(
      tester,
      KeyDownEvent(
        action: _action,
        context: _context,
        device: 'FAKE',
        payload: KeyPayload(settings: {}, coordinates: _coordinates, isInMultiAction: false),
      ),
    );
    final playing = painter(tester);
    await tester.pump(const Duration(seconds: 1));

    expect(painter(tester).shouldRepaint(playing), isTrue);
  });

  testWidgets('a touch tap toggles auto-play', (tester) async {
    await pumpDial(tester);

    await send(
      tester,
      TouchTapEvent(
        action: _action,
        context: _context,
        device: 'FAKE',
        payload: TouchTapPayload(settings: {}, coordinates: _coordinates, tapPos: [100, 50]),
      ),
    );
    final playing = painter(tester);
    await tester.pump(const Duration(seconds: 1));

    expect(painter(tester).shouldRepaint(playing), isTrue);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/animation_key.dart';
import 'package:streamdeck_flutter_example/widgets/animations/bounce_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/pulse_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/spiral_animation.dart';
import 'package:streamdeck_flutter_example/widgets/animations/wave_animation.dart';

import '../../test/helpers.dart';

const _color = Colors.blue;
const _context = 'enc_0';
final _coordinates = Coordinates(column: 0, row: 0);

/// Each animation with a speed, and how long one loop takes at speed 1.
final _styles = <String, ({Widget Function(double speed) build, Duration period})>{
  'pulse': (build: (speed) => PulseAnimation(color: _color, speed: speed), period: const Duration(seconds: 2)),
  'wave': (build: (speed) => WaveAnimation(color: _color, speed: speed), period: const Duration(seconds: 3)),
  'bounce': (
    build: (speed) => BounceAnimation(color: _color, speed: speed),
    period: const Duration(milliseconds: 2500),
  ),
  'spiral': (build: (speed) => SpiralAnimation(color: _color, speed: speed), period: const Duration(seconds: 5)),
};

double _progress(WidgetTester tester) {
  final animation = tester.widget<AnimatedBuilder>(find.byType(AnimatedBuilder).last).animation;
  return (animation as Animation<double>).value;
}

/// Pumps [fraction] of a loop that takes [period], after the ticker's first frame.
Future<void> _advance(WidgetTester tester, Duration period, double fraction) async {
  await tester.pump();
  await tester.pump(period * fraction);
}

void main() {
  setUpAll(() {
    registerFallbackValue(GlobalKey());
    registerFallbackValue(fallbackActionInfo);
  });

  _styles.forEach((name, style) {
    group(name, () {
      for (final speed in [2.0, 0.5]) {
        testWidgets('runs at the new speed after changing to $speed', (tester) async {
          await tester.pumpWidget(style.build(1.0));
          await _advance(tester, style.period, 0.1);
          final before = _progress(tester);

          await tester.pumpWidget(style.build(speed));
          await _advance(tester, style.period, 0.1);

          expect(_progress(tester) - before, closeTo(0.1 * speed, 0.01));
        });
      }

      testWidgets('stays at the same point in its loop when the speed changes', (tester) async {
        await tester.pumpWidget(style.build(1.0));
        await _advance(tester, style.period, 0.4);
        final before = _progress(tester);

        await tester.pumpWidget(style.build(3.0));
        await tester.pump();

        expect(_progress(tester), closeTo(before, 0.001));
      });
    });
  });

  group('AnimationKey', () {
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

    _styles.forEach((name, style) {
      testWidgets('turning the dial changes the speed of $name', (tester) async {
        await tester.pumpWidget(
          streamDeckHarness(
            action: encoderActionInfo(
              actionUuid: 'com.example.flutter.animation',
              instanceId: _context,
              settings: {'animation': name, 'color': '#2196f3', 'speed': 1.0},
            ),
            client: client,
            raster: raster,
            child: const AnimationKey(defaultColor: _color),
          ),
        );
        await _advance(tester, style.period, 0.1);
        final before = _progress(tester);

        events.add(
          DialRotateEvent(
            action: 'com.example.flutter.animation',
            context: _context,
            device: 'FAKE',
            payload: DialRotatePayload(settings: {}, coordinates: _coordinates, ticks: 10, pressed: false),
          ),
        );
        await tester.pump(); // delivers the event, which sets the speed to 2
        await tester.pump(); // rebuilds with it
        await _advance(tester, style.period, 0.1);

        expect(_progress(tester) - before, closeTo(0.2, 0.01));
      });
    });
  });
}

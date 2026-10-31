import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_simulator/src/deck_view.dart';
import 'package:streamdeck_simulator/src/plugin_bundle.dart';
import 'package:streamdeck_simulator/src/simulator.dart';
import 'package:streamdeck_simulator/src/slot.dart';

const _both = 'com.test.both';
const _keyOnly = 'com.test.key';

/// Records input instead of sending it, so these tests only exercise the window.
class _RecordingSimulator extends Simulator {
  _RecordingSimulator(super.bundle);

  final calls = <String>[];

  @override
  void keyDown(Slot slot) => calls.add('keyDown ${slot.id}');

  @override
  void keyUp(Slot slot) => calls.add('keyUp ${slot.id}');

  @override
  void dialDown(Slot slot) => calls.add('dialDown ${slot.id}');

  @override
  void dialUp(Slot slot) => calls.add('dialUp ${slot.id}');

  @override
  void dialRotate(Slot slot, int ticks, {bool pressed = false}) => calls.add('rotate ${slot.id} $ticks');

  @override
  void touchTap(Slot slot, int x, int y, {bool hold = false}) => calls.add('touch ${slot.id} $x,$y hold=$hold');
}

void main() {
  late _RecordingSimulator simulator;

  setUp(() {
    final parent = Directory.systemTemp.createTempSync('deck_view_test');
    addTearDown(() => parent.deleteSync(recursive: true));
    final dir = Directory('${parent.path}/com.test.sdPlugin')..createSync();
    File('${dir.path}/manifest.json').writeAsStringSync(
      jsonEncode({
        'UUID': 'com.test',
        'Name': 'Test Plugin',
        'CodePath': 'missing',
        'Actions': [
          {
            'UUID': _both,
            'Name': 'Both',
            'Controllers': ['Keypad', 'Encoder'],
          },
          {'UUID': _keyOnly, 'Name': 'Key only'},
        ],
      }),
    );
    simulator = _RecordingSimulator(PluginBundle(dir.path));
    simulator.actions = simulator.bundle.actions;
  });

  Future<void> pumpDeck(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(home: DeckView(simulator: simulator)));
  }

  /// Slots are drawn in order, and empty ones show a `+`.
  Finder emptySlots() => find.text('+');

  testWidgets('clicking an empty key offers its actions and places the choice', (tester) async {
    await pumpDeck(tester);

    await tester.tap(emptySlots().first);
    await tester.pumpAndSettle();
    expect(find.text('Both'), findsOneWidget);
    expect(find.text('Key only'), findsOneWidget);

    await tester.tap(find.text('Key only'));
    await tester.pumpAndSettle();

    expect(simulator.slotById('key-0-0').action, _keyOnly);
    expect(find.text('Key only'), findsOneWidget);
  });

  testWidgets('an empty touch strip only offers actions that support dials', (tester) async {
    await pumpDeck(tester);

    await tester.tap(emptySlots().at(8));
    await tester.pumpAndSettle();

    expect(find.text('Both'), findsOneWidget);
    expect(find.text('Key only'), findsNothing);
  });

  testWidgets('clicking a placed key presses and releases it', (tester) async {
    simulator.place(simulator.slotById('key-0-0'), _both);
    await pumpDeck(tester);

    await tester.tap(find.text('Both'));
    await tester.pump();

    expect(simulator.calls, ['keyDown key-0-0', 'keyUp key-0-0']);
  });

  testWidgets('right-clicking a placed key can remove it', (tester) async {
    final slot = simulator.slotById('key-0-0');
    simulator.place(slot, _both);
    await pumpDeck(tester);

    await tester.tap(find.text('Both'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(slot.isPlaced, isFalse);
  });

  group('a placed dial', () {
    setUp(() => simulator.place(simulator.slotById('encoder-0'), _both));

    Finder dialKnob() => find.byWidgetPredicate((widget) {
      return widget is Container && (widget.decoration as BoxDecoration?)?.shape == BoxShape.circle;
    });

    testWidgets('the arrows rotate it one tick', (tester) async {
      await pumpDeck(tester);

      await tester.tap(find.byTooltip('Rotate right').first);
      await tester.tap(find.byTooltip('Rotate left').first);

      expect(simulator.calls, ['rotate encoder-0 1', 'rotate encoder-0 -1']);
    });

    testWidgets('scrolling over it rotates it, a tick per 20 pixels', (tester) async {
      await pumpDeck(tester);
      final center = tester.getCenter(dialKnob().first);
      final mouse = TestPointer(1, PointerDeviceKind.mouse);
      await tester.sendEventToBinding(mouse.hover(center));

      await tester.sendEventToBinding(mouse.scroll(const Offset(0, 50)));
      await tester.sendEventToBinding(mouse.scroll(const Offset(0, -10)));
      await tester.pump();

      expect(simulator.calls, ['rotate encoder-0 2']);
    });

    testWidgets('clicking the middle presses and releases it', (tester) async {
      await pumpDeck(tester);

      await tester.tap(dialKnob().first);
      await tester.pump();

      expect(simulator.calls, ['dialDown encoder-0', 'dialUp encoder-0']);
    });

    testWidgets('clicking the strip taps at that position', (tester) async {
      await pumpDeck(tester);

      await tester.tap(find.text('Both'));
      await tester.pump(const Duration(milliseconds: 400));

      expect(simulator.calls.single, startsWith('touch encoder-0'));
      expect(simulator.calls.single, endsWith('hold=false'));
    });

    testWidgets('holding the strip sends a held tap', (tester) async {
      await pumpDeck(tester);

      await tester.longPress(find.text('Both'));
      await tester.pump();

      expect(simulator.calls.single, startsWith('touch encoder-0'));
      expect(simulator.calls.single, endsWith('hold=true'));
    });
  });

  testWidgets('a control with nothing placed sends no input', (tester) async {
    await pumpDeck(tester);

    final rotate = tester.widget<IconButton>(find.widgetWithIcon(IconButton, Icons.chevron_right).first);

    expect(rotate.onPressed, isNull);
    expect(simulator.calls, isEmpty);
  });

  testWidgets('the log panel shows the status and counts warnings', (tester) async {
    simulator.warnings.add('something');
    await pumpDeck(tester);

    expect(find.textContaining('Test Plugin'), findsOneWidget);
    expect(find.text('1 protocol warning(s)'), findsOneWidget);
  });
}

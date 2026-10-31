import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

import 'helpers.dart';

const _idleWindow = Duration(milliseconds: 300);

Future<void> _waitForFrames(List<RenderTask> frames, int count) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (frames.length < count) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Expected $count frames, got ${frames.length}');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  setUpAll(() {
    registerFallbackValue(fallbackActionInfo);
    registerFallbackValue(GlobalKey());
  });

  testWidgets('a non-animating tile sends one frame per visual change', (tester) async {
    final client = MockClient();
    stubStreamDeckDefaults(client, MockRaster());
    final raster = Raster();
    final color = ValueNotifier<Color>(Colors.red);
    addTearDown(color.dispose);
    final frames = <RenderTask>[];
    final subscription = raster.tasks.listen(frames.add);
    final layout = Layout.sdPlus();

    await tester.pumpWidget(
      MaterialApp(
        home: StreamDeck(
          client: client,
          raster: raster,
          layout: layout,
          action: keypadActionInfo(instanceId: 'ctx'),
          child: SizedBox(
            width: layout.width,
            height: layout.height,
            child: Stack(
              children: [
                Keypad(
                  builder: (_) => ValueListenableBuilder<Color>(
                    valueListenable: color,
                    builder: (_, value, _) => ColoredBox(color: value),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.runAsync(() async {
      raster.start();
      await _waitForFrames(frames, 1);
      await Future<void>.delayed(_idleWindow);
    });
    expect(frames, hasLength(1), reason: 'an unchanged tile must not be sent again');

    color.value = Colors.blue;
    await tester.pump();

    await tester.runAsync(() async {
      await _waitForFrames(frames, 2);
      await Future<void>.delayed(_idleWindow);
      await subscription.cancel();
      raster.dispose();
    });
    expect(frames, hasLength(2), reason: 'one change must send exactly one frame');
    expect(frames.last.bytes, isNot(frames.first.bytes));
  });
}

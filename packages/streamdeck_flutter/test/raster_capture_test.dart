import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

import 'helpers.dart';

const _idleWindow = Duration(milliseconds: 300);

Future<void> _waitForFrames(List<Tile> frames, int count) async {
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
    final frames = <Tile>[];
    final subscription = raster.frames.listen(frames.add);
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

  testWidgets('a repaint inside a nested RepaintBoundary sends a frame', (tester) async {
    final client = MockClient();
    stubStreamDeckDefaults(client, MockRaster());
    final raster = Raster();
    final color = ValueNotifier<Color>(Colors.red);
    addTearDown(color.dispose);
    final frames = <Tile>[];
    final subscription = raster.frames.listen(frames.add);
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
                  builder: (_) => RepaintBoundary(
                    child: ValueListenableBuilder<Color>(
                      valueListenable: color,
                      builder: (_, value, _) => ColoredBox(color: value),
                    ),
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

  testWidgets('tiles are captured at the full size of a Stream Deck + display', (tester) async {
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final client = MockClient();
    stubStreamDeckDefaults(client, MockRaster());
    final raster = Raster();
    final frames = <Tile>[];
    final subscription = raster.frames.listen(frames.add);
    const uuid = 'com.test.tile';

    await tester.pumpWidget(
      MaterialApp(
        home: StreamDeckDeviceWidget(
          device: const DeviceInfo(
            id: 'device',
            name: 'Deck',
            size: DeviceSize(columns: 4, rows: 2),
            type: DeviceType.streamDeckPlus,
          ),
          layout: Layout.sdPlus(),
          raster: raster,
          client: client,
          actions: [
            keypadActionInfo(actionUuid: uuid, instanceId: 'key'),
            encoderActionInfo(actionUuid: uuid, instanceId: 'dial'),
          ],
          actionsById: {
            'tile': ManifestAction(
              id: 'tile',
              name: 'Tile',
              states: const [ManifestState(image: 'x')],
              builder: (_) => StreamDeckAction(builder: (_) => const ColoredBox(color: Colors.red)),
            ),
          },
        ),
      ),
    );
    await tester.pump();

    await tester.runAsync(() async {
      raster.start();
      await _waitForFrames(frames, 2);
      await subscription.cancel();
      raster.dispose();
    });

    final sizes = {for (final frame in frames) frame.action.context: _pngSize(frame.bytes)};
    expect(sizes['key'], (120, 120));
    expect(sizes['dial'], (200, 100));
  });
}

(int, int) _pngSize(List<int> png) {
  final data = ByteData.sublistView(Uint8List.fromList(png));
  return (data.getUint32(16), data.getUint32(20));
}

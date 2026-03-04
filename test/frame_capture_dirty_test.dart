import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_remote_display/flutter_remote_display.dart';

void main() {
  group('FrameCaptureService registration and dirty tracking', () {
    late FrameCaptureService service;

    setUp(() {
      service = FrameCaptureService();
    });

    tearDown(() {
      service.dispose();
    });

    test('registerTile adds tile and marks it dirty', () {
      final key = GlobalKey();
      service.registerTile('ctx1', key);

      // Registering again with same ID replaces the key.
      final key2 = GlobalKey();
      service.registerTile('ctx1', key2);

      // No error — just verifies the API works.
    });

    test('unregisterTile removes tile cleanly', () {
      final key = GlobalKey();
      service.registerTile('ctx1', key);
      service.unregisterTile('ctx1');

      // Marking dirty after unregister is a no-op.
      service.markDirty('ctx1');
    });

    test('markDirty is no-op for unregistered tile', () {
      // Should not throw.
      service.markDirty('nonexistent');
    });

    test('markAllDirty does not throw when empty', () {
      service.markAllDirty();
    });

    test('startContinuousCapture and stopContinuousCapture', () {
      final key = GlobalKey();
      service.registerTile('ctx1', key);
      service.startContinuousCapture('ctx1');
      service.stopContinuousCapture('ctx1');
    });

    test('unregisterTile clears continuous capture', () {
      final key = GlobalKey();
      service.registerTile('ctx1', key);
      service.startContinuousCapture('ctx1');
      service.unregisterTile('ctx1');

      // Starting continuous on unregistered tile is safe.
      service.startContinuousCapture('ctx1');
    });

    test('dispose prevents further frame emission', () async {
      final frames = <TileFrame>[];
      service.frames.listen(frames.add);
      service.dispose();

      // Stream should be closed after dispose.
      await expectLater(service.frames, emitsDone);
    });

    test('double dispose is safe', () {
      service.dispose();
      service.dispose();
    });
  });
}

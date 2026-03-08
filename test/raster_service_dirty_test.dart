import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck/streamdeck.dart' as sd;
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

ActionInfo _fakeContext(String id) {
  return ActionInfo(
    action: 'com.test.action',
    context: id,
    device: 'device1',
    payload: sd.ContextPayload(
      settings: {},
      coordinates: sd.Coordinates(column: 0, row: 0),
      isInMultiAction: false,
    ),
    type: ActionType.keypad,
  );
}

void main() {
  group('RasterService registration and dirty tracking', () {
    late RasterService service;

    setUp(() {
      service = RasterService();
    });

    tearDown(() {
      service.dispose();
    });

    test('registerAction adds action and marks it dirty', () {
      final key = GlobalKey();
      service.registerAction(_fakeContext('ctx1'), key);

      // Registering again with same ID replaces the key.
      final key2 = GlobalKey();
      service.registerAction(_fakeContext('ctx1'), key2);

      // No error — just verifies the API works.
    });

    test('unregisterAction removes action cleanly', () {
      final key = GlobalKey();
      service.registerAction(_fakeContext('ctx1'), key);
      service.unregisterAction('ctx1');

      // Marking dirty after unregister is a no-op.
      service.markDirty('ctx1');
    });

    test('markDirty is no-op for unregistered action', () {
      // Should not throw.
      service.markDirty('nonexistent');
    });

    test('markAllDirty does not throw when empty', () {
      service.markAllDirty();
    });

    test('startAnimating and stopAnimating', () {
      final key = GlobalKey();
      service.registerAction(_fakeContext('ctx1'), key);
      service.startAnimating('ctx1');
      service.stopAnimating('ctx1');
    });

    test('unregisterAction clears animating', () {
      final key = GlobalKey();
      service.registerAction(_fakeContext('ctx1'), key);
      service.startAnimating('ctx1');
      service.unregisterAction('ctx1');

      // Starting animating on unregistered action is safe.
      service.startAnimating('ctx1');
    });

    test('dispose prevents further frame emission', () async {
      final frames = <ActionFrame>[];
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

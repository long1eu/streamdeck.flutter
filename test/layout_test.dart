import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

void main() {
  group('StreamDeckLayout.sdPlusDeviceId', () {
    test('returns SD+ device ID when present', () {
      final info = {
        'devices': [
          {'id': 'iphone-123', 'name': 'iPhone', 'type': 3},
          {'id': 'sdplus-456', 'name': 'Stream Deck +', 'type': 7},
        ],
      };
      expect(StreamDeckLayout.sdPlusDeviceId(info), 'sdplus-456');
    });

    test('returns null when no SD+ is connected', () {
      final info = {
        'devices': [
          {'id': 'iphone-123', 'name': 'iPhone', 'type': 3},
        ],
      };
      expect(StreamDeckLayout.sdPlusDeviceId(info), isNull);
    });

    test('returns null when devices list is missing', () {
      expect(StreamDeckLayout.sdPlusDeviceId({}), isNull);
    });

    test('returns null when devices list is empty', () {
      final info = {'devices': <dynamic>[]};
      expect(StreamDeckLayout.sdPlusDeviceId(info), isNull);
    });

    test('handles type as num (double from JSON)', () {
      final info = {
        'devices': [
          {'id': 'sdplus-789', 'name': 'Stream Deck +', 'type': 7.0},
        ],
      };
      expect(StreamDeckLayout.sdPlusDeviceId(info), 'sdplus-789');
    });

    test('handles missing type field gracefully', () {
      final info = {
        'devices': [
          {'id': 'unknown-1', 'name': 'Mystery Device'},
        ],
      };
      expect(StreamDeckLayout.sdPlusDeviceId(info), isNull);
    });

    test('handles non-map device entries gracefully', () {
      final info = {
        'devices': ['not a map', 42],
      };
      expect(StreamDeckLayout.sdPlusDeviceId(info), isNull);
    });

    test('returns first SD+ when multiple are connected', () {
      final info = {
        'devices': [
          {'id': 'sdplus-a', 'name': 'Stream Deck + A', 'type': 7},
          {'id': 'sdplus-b', 'name': 'Stream Deck + B', 'type': 7},
        ],
      };
      expect(StreamDeckLayout.sdPlusDeviceId(info), 'sdplus-a');
    });
  });

  group('StreamDeckLayout.sdPlus', () {
    const layout = StreamDeckLayout.sdPlus();

    test('has correct key grid dimensions', () {
      expect(layout.keyCols, 4);
      expect(layout.keyRows, 2);
      expect(layout.keySize, 122);
    });

    test('has correct encoder dimensions', () {
      expect(layout.encoderCols, 4);
      expect(layout.touchSlotWidth, 200);
      expect(layout.touchHeight, 100);
      expect(layout.touchTop, 380);
      expect(layout.hasEncoders, isTrue);
    });

    test('has correct canvas dimensions', () {
      expect(layout.canvasWidth, 800);
      expect(layout.canvasHeight, 480);
    });

    test('step values match size + gap', () {
      expect(layout.keyStepH, layout.keySize + layout.keyGapH);
      expect(layout.keyStepV, layout.keySize + layout.keyGapV);
    });
  });

  group('StreamDeckLayout.keyOrigin', () {
    const layout = StreamDeckLayout.sdPlus();

    test('returns correct origin for (0, 0)', () {
      final origin = layout.keyOrigin(0, 0);
      expect(origin.dx, layout.keyMarginLeft);
      expect(origin.dy, layout.keyMarginTop);
    });

    test('returns correct origin for (1, 0)', () {
      final origin = layout.keyOrigin(1, 0);
      expect(origin.dx, layout.keyMarginLeft + layout.keyStepH);
      expect(origin.dy, layout.keyMarginTop);
    });

    test('returns correct origin for (0, 1)', () {
      final origin = layout.keyOrigin(0, 1);
      expect(origin.dx, layout.keyMarginLeft);
      expect(origin.dy, layout.keyMarginTop + layout.keyStepV);
    });
  });

  group('StreamDeckLayout.keyCenter', () {
    const layout = StreamDeckLayout.sdPlus();

    test('returns center of key at (0, 0)', () {
      final center = layout.keyCenter(0, 0);
      final origin = layout.keyOrigin(0, 0);
      expect(center.dx, origin.dx + layout.keySize / 2);
      expect(center.dy, origin.dy + layout.keySize / 2);
    });
  });

  group('StreamDeckLayout.touchCenter', () {
    const layout = StreamDeckLayout.sdPlus();

    test('returns center of touch slot', () {
      final center = layout.touchCenter();
      expect(center.dx, layout.touchSlotWidth / 2);
      expect(center.dy, layout.touchHeight / 2);
    });
  });

  group('StreamDeckLayout custom', () {
    test('device without encoders reports hasEncoders false', () {
      const layout = StreamDeckLayout(
        keyCols: 5,
        keyRows: 3,
        keySize: 72,
        keyMarginLeft: 10,
        keyMarginTop: 10,
        keyGapH: 10,
        keyGapV: 10,
        canvasWidth: 480,
        canvasHeight: 272,
      );
      expect(layout.hasEncoders, isFalse);
      expect(layout.encoderCols, 0);
    });
  });
}

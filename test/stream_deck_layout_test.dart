import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_remote_display/flutter_remote_display.dart';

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

  group('StreamDeckLayout.keyOrigin', () {
    test('returns correct origin for (0, 0)', () {
      final origin = StreamDeckLayout.keyOrigin(0, 0);
      expect(origin.dx, StreamDeckLayout.keyMarginLeft);
      expect(origin.dy, StreamDeckLayout.keyMarginTop);
    });

    test('returns correct origin for (1, 0)', () {
      final origin = StreamDeckLayout.keyOrigin(1, 0);
      expect(
        origin.dx,
        StreamDeckLayout.keyMarginLeft + StreamDeckLayout.keyStepH,
      );
      expect(origin.dy, StreamDeckLayout.keyMarginTop);
    });

    test('returns correct origin for (0, 1)', () {
      final origin = StreamDeckLayout.keyOrigin(0, 1);
      expect(origin.dx, StreamDeckLayout.keyMarginLeft);
      expect(
        origin.dy,
        StreamDeckLayout.keyMarginTop + StreamDeckLayout.keyStepV,
      );
    });

    test('step constants match size + gap', () {
      expect(
        StreamDeckLayout.keyStepH,
        StreamDeckLayout.keySize + StreamDeckLayout.keyGapH,
      );
      expect(
        StreamDeckLayout.keyStepV,
        StreamDeckLayout.keySize + StreamDeckLayout.keyGapV,
      );
    });
  });
}

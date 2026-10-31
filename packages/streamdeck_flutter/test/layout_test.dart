import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

void main() {
  group('Layout.sdPlus', () {
    final layout = Layout.sdPlus();

    test('has correct key grid dimensions', () {
      expect(layout.columns, 4);
      expect(layout.rows, 2);
      expect(layout.keyWidth, 118);
    });

    test('has correct encoder dimensions', () {
      expect(layout.encoders, 4);
      expect(layout.touchWidth, 200);
      expect(layout.touchHeight, 100);
      expect(layout.hasEncoders, isTrue);
    });

    test('packed dimensions are correct', () {
      expect(layout.width, isPositive);
      expect(layout.height, isPositive);
    });
  });

  group('Layout.forDevice', () {
    test('Stream Deck has 5x3 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeck)!;
      expect(layout.columns, 5);
      expect(layout.rows, 3);
      expect(layout.keyWidth, 72);
      expect(layout.hasEncoders, isFalse);
    });

    test('Stream Deck Mini has 3x2 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeckMini)!;
      expect(layout.columns, 3);
      expect(layout.rows, 2);
      expect(layout.keyWidth, 80);
    });

    test('Stream Deck XL has 8x4 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeckXL)!;
      expect(layout.columns, 8);
      expect(layout.rows, 4);
      expect(layout.keyWidth, 96);
    });

    test('Stream Deck + has 4 encoders', () {
      final layout = Layout.forDevice(DeviceType.streamDeckPlus)!;
      expect(layout.columns, 4);
      expect(layout.rows, 2);
      expect(layout.hasEncoders, isTrue);
      expect(layout.encoders, 4);
    });

    test('Stream Deck + XL has 9x4 grid and 6 encoders', () {
      final layout = Layout.forDevice(DeviceType.streamDeckPlusXL)!;
      expect(layout.columns, 9);
      expect(layout.rows, 4);
      expect(layout.keyWidth, 92);
      expect(layout.encoders, 6);
      expect(layout.touchWidth, 200);
      expect(layout.touchHeight, 100);
    });

    test('Stream Deck Studio has 8x4 grid and 2 encoders', () {
      final layout = Layout.forDevice(DeviceType.streamDeckStudio)!;
      expect(layout.columns, 8);
      expect(layout.rows, 4);
      expect(layout.encoders, 2);
    });

    test('Stream Deck Neo has 4x2 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeckNeo)!;
      expect(layout.columns, 4);
      expect(layout.rows, 2);
      expect(layout.keyWidth, 72);
      expect(layout.hasEncoders, isFalse);
    });

    test('Galleon 100 SD has 3x4 grid and 2 encoders', () {
      final layout = Layout.forDevice(DeviceType.galleon100SD)!;
      expect(layout.columns, 3);
      expect(layout.rows, 4);
      expect(layout.keyWidth, 72);
      expect(layout.encoders, 2);
    });

    test('Virtual Stream Deck has 5x3 grid', () {
      final layout = Layout.forDevice(DeviceType.virtualStreamDeck)!;
      expect(layout.columns, 5);
      expect(layout.rows, 3);
      expect(layout.keyWidth, 72);
    });

    test('unsupported devices return null', () {
      for (final type in [
        DeviceType.corsairGKeys,
        DeviceType.corsairVoyager,
        DeviceType.scufController,
        DeviceType.streamDeckPedal,
      ]) {
        expect(Layout.forDevice(type), isNull, reason: '${type.label} should return null');
      }
    });

    test('device without encoders reports hasEncoders false', () {
      final layout = Layout.forDevice(DeviceType.streamDeck)!;
      expect(layout.hasEncoders, isFalse);
      expect(layout.encoders, 0);
    });
  });
}

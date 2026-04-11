import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

void main() {
  group('Layout.sdPlus', () {
    const layout = Layout.sdPlus();

    test('has correct key grid dimensions', () {
      expect(layout.keyCols, 4);
      expect(layout.keyRows, 2);
      expect(layout.keySize, 118);
    });

    test('has correct encoder dimensions', () {
      expect(layout.encoderCols, 4);
      expect(layout.touchSlotWidth, 200);
      expect(layout.touchHeight, 100);
      expect(layout.hasEncoders, isTrue);
    });

    test('packed dimensions are correct', () {
      // keysW = 12*2 + 4*118 + 3*12 = 532, dialsW = 12*2 + 4*200 = 824
      expect(layout.packedWidth, 824);
      // keysH = 12*2 + 2*118 + 1*12 = 272, dialsH = 12 + 100 = 112
      expect(layout.packedHeight, 384);
    });
  });

  group('Layout.forDevice', () {
    test('Stream Deck has 5x3 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeck)!;
      expect(layout.keyCols, 5);
      expect(layout.keyRows, 3);
      expect(layout.keySize, 72);
      expect(layout.hasEncoders, isFalse);
    });

    test('Stream Deck Mini has 3x2 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeckMini)!;
      expect(layout.keyCols, 3);
      expect(layout.keyRows, 2);
      expect(layout.keySize, 80);
    });

    test('Stream Deck XL has 8x4 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeckXL)!;
      expect(layout.keyCols, 8);
      expect(layout.keyRows, 4);
      expect(layout.keySize, 96);
    });

    test('Stream Deck + has 4 encoders', () {
      final layout = Layout.forDevice(DeviceType.streamDeckPlus)!;
      expect(layout.keyCols, 4);
      expect(layout.keyRows, 2);
      expect(layout.hasEncoders, isTrue);
      expect(layout.encoderCols, 4);
    });

    test('Stream Deck + XL has 9x4 grid and 6 encoders', () {
      final layout = Layout.forDevice(DeviceType.streamDeckPlusXL)!;
      expect(layout.keyCols, 9);
      expect(layout.keyRows, 4);
      expect(layout.keySize, 92);
      expect(layout.encoderCols, 6);
      expect(layout.touchSlotWidth, 200);
      expect(layout.touchHeight, 100);
    });

    test('Stream Deck Studio has 8x4 grid and 2 encoders', () {
      final layout = Layout.forDevice(DeviceType.streamDeckStudio)!;
      expect(layout.keyCols, 8);
      expect(layout.keyRows, 4);
      expect(layout.encoderCols, 2);
      expect(layout.touchSlotWidth, 0);
      expect(layout.touchHeight, 0);
    });

    test('Stream Deck Neo has 4x2 grid', () {
      final layout = Layout.forDevice(DeviceType.streamDeckNeo)!;
      expect(layout.keyCols, 4);
      expect(layout.keyRows, 2);
      expect(layout.keySize, 72);
      expect(layout.hasEncoders, isFalse);
    });

    test('Galleon 100 SD has 3x4 grid and 2 encoders', () {
      final layout = Layout.forDevice(DeviceType.galleon100SD)!;
      expect(layout.keyCols, 3);
      expect(layout.keyRows, 4);
      expect(layout.keySize, 72);
      expect(layout.encoderCols, 2);
    });

    test('Virtual Stream Deck has 5x3 grid', () {
      final layout = Layout.forDevice(DeviceType.virtualStreamDeck)!;
      expect(layout.keyCols, 5);
      expect(layout.keyRows, 3);
      expect(layout.keySize, 72);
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
      expect(layout.encoderCols, 0);
    });
  });
}

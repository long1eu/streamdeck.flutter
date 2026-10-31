import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';
import 'package:streamdeck_flutter_example/widgets/panorama.dart';

void main() {
  group('panorama geometry (Stream Deck +)', () {
    final layout = Layout.sdPlus();
    final world = panoramaWorld(layout);

    Rect key(int col, int row) => tileWorldRect(layout, false, col, row);
    Rect dial(int col) => tileWorldRect(layout, true, col, 0);

    test('world spans the dial strip width', () {
      expect(world.width, layout.touchWidth * layout.encoders);
    });

    test('every key tile is key-sized and inside the world', () {
      for (var row = 0; row < layout.rows; row++) {
        for (var col = 0; col < layout.columns; col++) {
          final r = key(col, row);
          expect(r.width, layout.keyWidth);
          expect(r.height, layout.keyHeight);
          expect(r.left, greaterThanOrEqualTo(0));
          expect(r.right, lessThanOrEqualTo(world.width));
          expect(r.bottom, lessThanOrEqualTo(world.height));
        }
      }
    });

    test('every dial tile is touch-sized and inside the world', () {
      for (var col = 0; col < layout.encoders; col++) {
        final r = dial(col);
        expect(r.width, layout.touchWidth);
        expect(r.height, layout.touchHeight);
        expect(r.left, greaterThanOrEqualTo(0));
        expect(r.right, lessThanOrEqualTo(world.width));
      }
    });

    test('each key column is centered over its dial column', () {
      for (var col = 0; col < layout.columns; col++) {
        expect(key(col, 0).center.dx, closeTo(dial(col).center.dx, 1e-9));
      }
    });

    test('keys do not overlap horizontally and ascend left to right', () {
      for (var col = 1; col < layout.columns; col++) {
        expect(key(col, 0).left, greaterThanOrEqualTo(key(col - 1, 0).right));
      }
    });

    test('key rows do not overlap and the strip sits below all keys', () {
      final lastRowBottom = key(0, layout.rows - 1).bottom;
      expect(key(0, 1).top, greaterThanOrEqualTo(key(0, 0).bottom));
      expect(dial(0).top, greaterThanOrEqualTo(lastRowBottom));
    });
  });
}

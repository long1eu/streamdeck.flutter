import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:streamdeck_flutter/src/png_worker.dart';

/// Opaque RGBA gradient with odd, non-square dimensions so row/stride bugs show.
Uint8List _gradient(int width, int height) {
  final rgba = Uint8List(width * height * 4);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      final i = (y * width + x) * 4;
      rgba[i] = x * 7 % 256;
      rgba[i + 1] = y * 11 % 256;
      rgba[i + 2] = (x + y) * 5 % 256;
      rgba[i + 3] = 255;
    }
  }
  return rgba;
}

void main() {
  group('PngWorker', () {
    late PngWorker worker;

    setUp(() => worker = PngWorker());
    tearDown(() => worker.dispose());

    test('encodes RGBA losslessly as an RGB PNG of the same size', () async {
      const width = 37;
      const height = 23;
      final rgba = _gradient(width, height);

      final bytes = await worker.encode(rgba, width, height);

      final decoded = img.decodePng(bytes!)!;
      expect(decoded.width, width);
      expect(decoded.height, height);
      expect(decoded.numChannels, 3);
      for (var y = 0; y < height; y++) {
        for (var x = 0; x < width; x++) {
          final i = (y * width + x) * 4;
          final pixel = decoded.getPixel(x, y);
          expect([pixel.r, pixel.g, pixel.b], [rgba[i], rgba[i + 1], rgba[i + 2]], reason: 'pixel ($x, $y)');
        }
      }
    });

    test('encodes concurrent requests independently', () async {
      final results = await Future.wait([worker.encode(_gradient(4, 4), 4, 4), worker.encode(_gradient(9, 2), 9, 2)]);

      expect(results.map((bytes) => img.decodePng(bytes!)!.width), [4, 9]);
    });

    test('returns null when the pixel buffer does not match the dimensions', () async {
      final bytes = await worker.encode(Uint8List(8), 4, 4);

      expect(bytes, isNull);
    });

    test('returns null after dispose', () async {
      worker.dispose();

      expect(await worker.encode(_gradient(2, 2), 2, 2), isNull);
    });
  });
}

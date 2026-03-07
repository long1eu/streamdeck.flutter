import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

void main() {
  group('RasterService.hashBytes', () {
    test('same input produces same hash', () {
      final data = Uint8List.fromList([1, 2, 3, 4, 5]);
      final hash1 = RasterService.hashBytes(data);
      final hash2 = RasterService.hashBytes(data);
      expect(hash1, hash2);
    });

    test('different input produces different hash', () {
      final data1 = Uint8List.fromList([1, 2, 3, 4, 5]);
      final data2 = Uint8List.fromList([5, 4, 3, 2, 1]);
      final hash1 = RasterService.hashBytes(data1);
      final hash2 = RasterService.hashBytes(data2);
      expect(hash1, isNot(hash2));
    });

    test('empty input returns FNV offset basis', () {
      final data = Uint8List(0);
      final hash = RasterService.hashBytes(data);
      expect(hash, 0x811c9dc5);
    });

    test('single byte matches known FNV-1a value', () {
      // FNV-1a for single byte 0: offset XOR 0 = offset, then * prime
      final data = Uint8List.fromList([0]);
      final hash = RasterService.hashBytes(data);
      expect(hash, (0x811c9dc5 * 0x01000193) & 0xFFFFFFFF);
    });
  });
}

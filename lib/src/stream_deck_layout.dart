import 'package:flutter/widgets.dart';

/// Stream Deck + physical layout (pixel measurements from template).
///
/// Keys: 4x2 grid, each 122x122px.
/// Touchscreen: 800x100px continuous strip below keys.
/// Total canvas: 800x480px.
class StreamDeckLayout {
  static const int keyCols = 4;
  static const int keyRows = 2;

  // Key grid
  static const double keySize = 122;
  static const double keyMarginLeft = 12;
  static const double keyMarginTop = 11;
  static const double keyGapH = 97;
  static const double keyGapV = 38;
  static const double keyStepH = keySize + keyGapH; // 219
  static const double keyStepV = keySize + keyGapV; // 160

  // Touchscreen (4 encoder slots)
  static const double touchSlotWidth = 200;
  static const double touchHeight = 100;
  static const double touchTop = 380;

  // Canvas
  static const double canvasWidth = 800;
  static const double canvasHeight = 480;

  /// Stream Deck device type for the SD+ (type 7).
  static const int sdPlusDeviceType = 7;

  /// Finds the SD+ device ID from the `info` map passed at registration.
  /// Returns `null` if no SD+ is connected.
  static String? sdPlusDeviceId(Map<String, dynamic> info) {
    final devices = info['devices'] as List<dynamic>?;
    if (devices == null) return null;
    for (final d in devices) {
      if (d is Map<String, dynamic> && (d['type'] as num?)?.toInt() == sdPlusDeviceType) {
        return d['id'] as String?;
      }
    }
    return null;
  }

  /// Key origin for grid position (col, row).
  static Offset keyOrigin(int col, int row) => Offset(
        keyMarginLeft + col * keyStepH,
        keyMarginTop + row * keyStepV,
      );
}

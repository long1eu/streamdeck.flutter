part of '../streamdeck_flutter.dart';


/// Physical layout description for a Stream Deck device.
///
/// Use named constructors for known devices, or create a custom layout
/// for unsupported hardware.
class StreamDeckLayout {
  const StreamDeckLayout({
    required this.keyCols,
    required this.keyRows,
    required this.keySize,
    required this.keyMarginLeft,
    required this.keyMarginTop,
    required this.keyGapH,
    required this.keyGapV,
    this.encoderCols = 0,
    this.touchSlotWidth = 0,
    this.touchHeight = 0,
    this.touchTop = 0,
    required this.canvasWidth,
    required this.canvasHeight,
  });

  /// Stream Deck + layout: 4x2 keys at 122px, 4 encoder touchscreen slots.
  const StreamDeckLayout.sdPlus()
      : keyCols = 4,
        keyRows = 2,
        keySize = 122,
        keyMarginLeft = 12,
        keyMarginTop = 11,
        keyGapH = 97,
        keyGapV = 38,
        encoderCols = 4,
        touchSlotWidth = 200,
        touchHeight = 100,
        touchTop = 380,
        canvasWidth = 800,
        canvasHeight = 480;

  // Key grid
  final int keyCols;
  final int keyRows;
  final double keySize;
  final double keyMarginLeft;
  final double keyMarginTop;
  final double keyGapH;
  final double keyGapV;

  // Encoder touchscreen (0 if device has no encoders)
  final int encoderCols;
  final double touchSlotWidth;
  final double touchHeight;
  final double touchTop;

  // Canvas
  final double canvasWidth;
  final double canvasHeight;

  // Computed
  double get keyStepH => keySize + keyGapH;
  double get keyStepV => keySize + keyGapV;
  bool get hasEncoders => encoderCols > 0;

  /// Key origin for grid position (col, row).
  Offset keyOrigin(int col, int row) => Offset(keyMarginLeft + col * keyStepH, keyMarginTop + row * keyStepV);

  /// Center point of a key at (col, row), for pointer injection.
  Offset keyCenter(int col, int row) => keyOrigin(col, row) + Offset(keySize / 2, keySize / 2);

  /// Center of an encoder touchscreen slot, for default tap position.
  Offset touchCenter() => Offset(touchSlotWidth / 2, touchHeight / 2);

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
}

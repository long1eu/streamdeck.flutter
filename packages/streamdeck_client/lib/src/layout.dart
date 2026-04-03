import 'package:streamdeck_client/src/connection.dart';

/// Physical layout for a Stream Deck device.
///
/// Use [Layout.forDevice] to get the layout for a specific
/// device type, or create a custom layout manually.
class Layout {
  const Layout({
    required this.keyCols,
    required this.keyRows,
    required this.keySize,
    this.encoderCols = 0,
    this.touchSlotWidth = 0,
    this.touchHeight = 0,
    this.keyMarginLeft = 12,
    this.keyMarginTop = 12,
    this.keyGap = 12,
    this.keyBorderRadius = 8,
  });

  /// Creates a layout from a connected device's reported data.
  ///
  /// Uses the device's actual grid size (columns × rows) and looks
  /// up key pixel size and encoder info from the device type.
  static Layout? fromDevice(DeviceData device) {
    final defaults = Layout.forDevice(device.type);
    if (defaults == null) return null;
    return Layout(
      keyCols: device.size.columns,
      keyRows: device.size.rows,
      keySize: defaults.keySize,
      encoderCols: defaults.encoderCols,
      touchSlotWidth: defaults.touchSlotWidth,
      touchHeight: defaults.touchHeight,
      keyMarginLeft: defaults.keyMarginLeft,
      keyMarginTop: defaults.keyMarginTop,
      keyGap: defaults.keyGap,
      keyBorderRadius: defaults.keyBorderRadius,
    );
  }

  /// Creates a layout for the given [DeviceType].
  ///
  /// Throws [UnsupportedError] for unsupported devices (Corsair GKeys,
  /// Corsair Voyager, SCUF Controller, Stream Deck Pedal).
  static Layout? forDevice(DeviceType type) {
    return switch (type) {
      DeviceType.streamDeck => const Layout(keyCols: 5, keyRows: 3, keySize: 72),
      DeviceType.streamDeckMini => const Layout(keyCols: 3, keyRows: 2, keySize: 80),
      DeviceType.streamDeckXL => const Layout(keyCols: 8, keyRows: 4, keySize: 96),
      DeviceType.streamDeckMobile => const Layout(keyCols: 8, keyRows: 8, keySize: 72),
      DeviceType.streamDeckPlus => const Layout.sdPlus(),
      DeviceType.streamDeckNeo => const Layout(keyCols: 4, keyRows: 2, keySize: 72),
      DeviceType.streamDeckStudio => const Layout(keyCols: 8, keyRows: 4, keySize: 96, encoderCols: 2),
      DeviceType.virtualStreamDeck => const Layout(keyCols: 5, keyRows: 3, keySize: 72),
      DeviceType.galleon100SD => const Layout(
        keyCols: 3,
        keyRows: 4,
        keySize: 72,
        encoderCols: 2,
        touchSlotWidth: 200,
        touchHeight: 100,
      ),
      DeviceType.streamDeckPlusXL => const Layout(
        keyCols: 9,
        keyRows: 4,
        keySize: 96,
        encoderCols: 6,
        touchSlotWidth: 200,
        touchHeight: 100,
      ),
      _ => null,
    };
  }

  /// Stream Deck + layout: 4×2 keys at 122px, 4 encoder strips.
  const Layout.sdPlus()
    : keyCols = 4,
      keyRows = 2,
      keySize = 122,
      encoderCols = 4,
      touchSlotWidth = 200,
      touchHeight = 100,
      keyMarginLeft = 12,
      keyMarginTop = 12,
      keyGap = 12,
      keyBorderRadius = 8;

  final int keyCols;
  final int keyRows;
  final double keySize;
  final int encoderCols;
  final double touchSlotWidth;
  final double touchHeight;

  /// Left margin before the first key column (px).
  final double keyMarginLeft;

  /// Top margin before the first key row (px).
  final double keyMarginTop;

  /// Gap between keys (px).
  final double keyGap;

  /// Border radius for key tiles in the preview (px).
  final double keyBorderRadius;

  bool get hasEncoders => encoderCols > 0;

  /// Packed canvas width including margins and gaps.
  double get packedWidth {
    final keysW = keyMarginLeft * 2 + keyCols * keySize + (keyCols - 1) * keyGap;
    final dialsW = keyMarginLeft * 2 + encoderCols * touchSlotWidth;
    return keysW > dialsW ? keysW : dialsW;
  }

  /// Packed canvas height including margins and gaps, with dials below.
  double get packedHeight {
    final keysH = keyMarginTop * 2 + keyRows * keySize + (keyRows - 1) * keyGap;
    final dialsH = hasEncoders ? keyGap + touchHeight : 0.0;
    return keysH + dialsH;
  }

  @override
  bool operator ==(Object other) =>
      other is Layout &&
      keyCols == other.keyCols &&
      keyRows == other.keyRows &&
      keySize == other.keySize &&
      encoderCols == other.encoderCols &&
      touchSlotWidth == other.touchSlotWidth &&
      touchHeight == other.touchHeight &&
      keyMarginLeft == other.keyMarginLeft &&
      keyMarginTop == other.keyMarginTop &&
      keyGap == other.keyGap &&
      keyBorderRadius == other.keyBorderRadius;

  @override
  int get hashCode => Object.hash(
        keyCols,
        keyRows,
        keySize,
        encoderCols,
        touchSlotWidth,
        touchHeight,
        keyMarginLeft,
        keyMarginTop,
        keyGap,
        keyBorderRadius,
      );
}

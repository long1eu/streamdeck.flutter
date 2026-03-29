part of '../streamdeck_flutter.dart';

/// Physical layout for a Stream Deck device.
///
/// Use [StreamDeckLayout.forDevice] to get the layout for a specific
/// device type, or create a custom layout manually.
class StreamDeckLayout {
  const StreamDeckLayout({
    required this.keyCols,
    required this.keyRows,
    required this.keySize,
    this.encoderCols = 0,
    this.touchSlotWidth = 0,
    this.touchHeight = 0,
  });

  /// Creates a layout from a connected device's reported data.
  ///
  /// Uses the device's actual grid size (columns × rows) and looks
  /// up key pixel size and encoder info from the device type.
  factory StreamDeckLayout.fromDevice(DeviceData device) {
    final defaults = StreamDeckLayout.forDevice(device.type);
    return StreamDeckLayout(
      keyCols: device.size.columns,
      keyRows: device.size.rows,
      keySize: defaults.keySize,
      encoderCols: defaults.encoderCols,
      touchSlotWidth: defaults.touchSlotWidth,
      touchHeight: defaults.touchHeight,
    );
  }

  /// Creates a layout for the given [DeviceType].
  ///
  /// Throws [UnsupportedError] for unsupported devices (Corsair GKeys,
  /// Corsair Voyager, SCUF Controller, Stream Deck Pedal).
  factory StreamDeckLayout.forDevice(DeviceType type) {
    return switch (type) {
      DeviceType.streamDeck => const StreamDeckLayout(keyCols: 5, keyRows: 3, keySize: 72),
      DeviceType.streamDeckMini => const StreamDeckLayout(keyCols: 3, keyRows: 2, keySize: 80),
      DeviceType.streamDeckXL => const StreamDeckLayout(keyCols: 8, keyRows: 4, keySize: 96),
      DeviceType.streamDeckMobile => const StreamDeckLayout(keyCols: 8, keyRows: 8, keySize: 72),
      DeviceType.streamDeckPlus => const StreamDeckLayout.sdPlus(),
      DeviceType.streamDeckNeo => const StreamDeckLayout(keyCols: 4, keyRows: 2, keySize: 72),
      DeviceType.streamDeckStudio => const StreamDeckLayout(keyCols: 8, keyRows: 4, keySize: 96, encoderCols: 2),
      DeviceType.virtualStreamDeck => const StreamDeckLayout(keyCols: 5, keyRows: 3, keySize: 72),
      DeviceType.galleon100SD => const StreamDeckLayout(
        keyCols: 3,
        keyRows: 4,
        keySize: 72,
        encoderCols: 2,
        touchSlotWidth: 200,
        touchHeight: 100,
      ),
      DeviceType.streamDeckPlusXL => const StreamDeckLayout(
        keyCols: 9,
        keyRows: 4,
        keySize: 96,
        encoderCols: 6,
        touchSlotWidth: 200,
        touchHeight: 100,
      ),
      DeviceType.corsairGKeys ||
      DeviceType.corsairVoyager ||
      DeviceType.scufController ||
      DeviceType.streamDeckPedal => throw UnsupportedError('${type.label} (type ${type.id}) is not supported'),
      _ => const StreamDeckLayout.sdPlus(),
    };
  }

  /// Stream Deck + layout: 4×2 keys at 122px, 4 encoder strips.
  const StreamDeckLayout.sdPlus()
    : keyCols = 4,
      keyRows = 2,
      keySize = 122,
      encoderCols = 4,
      touchSlotWidth = 200,
      touchHeight = 100;

  final int keyCols;
  final int keyRows;
  final double keySize;
  final int encoderCols;
  final double touchSlotWidth;
  final double touchHeight;

  bool get hasEncoders => encoderCols > 0;

  /// Packed canvas width — keys and dials side by side.
  double get packedWidth {
    final keysW = keyCols * keySize;
    final dialsW = encoderCols * touchSlotWidth;
    return keysW > dialsW ? keysW : dialsW;
  }

  /// Packed canvas height — keys stacked, dials below.
  double get packedHeight {
    final keysH = keyRows * keySize;
    final dialsH = hasEncoders ? touchHeight : 0;
    return keysH + dialsH;
  }
}

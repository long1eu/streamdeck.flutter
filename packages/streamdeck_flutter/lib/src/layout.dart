import 'dart:math';

import 'package:streamdeck_client/streamdeck_client.dart';

/// Physical layout for a Stream Deck device.
///
/// Pure data (logical pixels), with no Flutter/`dart:ui` dependency so the
/// client stays usable outside Flutter. The rendering layer maps these
/// numbers onto `Size`/`EdgeInsets`/`BorderRadius`.
///
/// Use [Layout.forDevice] to get the layout for a specific device type, or
/// create a custom layout manually.
class Layout {
  const Layout({
    required this.columns,
    required this.rows,
    required this.keyWidth,
    required this.keyHeight,
    this.encoders = 0,
    this.touchWidth = 0,
    this.touchHeight = 0,
    this.margin = 16,
    this.cornerRadius = 8,
  });

  /// Creates a layout from a connected device's reported data.
  ///
  /// Uses the device's actual grid size (columns × rows) and looks
  /// up key pixel size and encoder info from the device type.
  static Layout? fromDevice(DeviceInfo device) {
    final defaults = Layout.forDevice(device.type);
    if (defaults == null) return null;
    return Layout(
      columns: device.size.columns,
      rows: device.size.rows,
      keyWidth: defaults.keyWidth,
      keyHeight: defaults.keyHeight,
      margin: defaults.margin,
      cornerRadius: defaults.cornerRadius,
      encoders: defaults.encoders,
      touchWidth: defaults.touchWidth,
      touchHeight: defaults.touchHeight,
    );
  }

  /// Creates a layout for the given [DeviceType].
  ///
  /// Returns `null` for unsupported devices (Corsair GKeys, Corsair
  /// Voyager, SCUF Controller, Stream Deck Pedal).
  static Layout? forDevice(DeviceType type) {
    return switch (type) {
      DeviceType.streamDeck => const Layout(columns: 5, rows: 3, keyWidth: 72, keyHeight: 72),
      DeviceType.streamDeckMini => const Layout(columns: 3, rows: 2, keyWidth: 80, keyHeight: 80),
      DeviceType.streamDeckXL => const Layout(columns: 8, rows: 4, keyWidth: 96, keyHeight: 96),
      DeviceType.streamDeckMobile => const Layout(columns: 8, rows: 8, keyWidth: 72, keyHeight: 72),
      DeviceType.streamDeckPlus => Layout.sdPlus(),
      DeviceType.streamDeckNeo => const Layout(columns: 4, rows: 2, keyWidth: 72, keyHeight: 72),
      DeviceType.streamDeckStudio => const Layout(columns: 8, rows: 4, keyWidth: 96, keyHeight: 96, encoders: 2),
      DeviceType.virtualStreamDeck => const Layout(columns: 5, rows: 3, keyWidth: 72, keyHeight: 72),
      DeviceType.galleon100SD => const Layout(
        columns: 3,
        rows: 4,
        keyWidth: 72,
        keyHeight: 72,
        encoders: 2,
        touchWidth: 200,
        touchHeight: 100,
      ),
      DeviceType.streamDeckPlusXL => const Layout(
        columns: 9,
        rows: 4,
        keyWidth: 92,
        keyHeight: 92,
        encoders: 6,
        touchWidth: 200,
        touchHeight: 100,
      ),
      _ => null,
    };
  }

  /// Stream Deck + layout: 4×2 keys at 118px, 4 encoder strips.
  const Layout.sdPlus()
    : columns = 4,
      rows = 2,
      keyWidth = 118,
      keyHeight = 118,
      encoders = 4,
      touchWidth = 200,
      touchHeight = 100,
      margin = 16,
      cornerRadius = 8;

  final int columns;
  final int rows;
  final double keyWidth;
  final double keyHeight;
  final double margin;
  final double cornerRadius;
  final double touchWidth;
  final double touchHeight;
  final int encoders;

  bool get hasEncoders => encoders > 0;

  /// Packed canvas width including margins and gaps.
  double get width {
    final keyTotal = columns * (keyWidth + 2 * margin);
    final encodersTotal = touchWidth * encoders + 2 * margin;
    return max(keyTotal, encodersTotal);
  }

  /// Packed canvas height including margins and gaps, with dials below.
  double get height {
    return (keyHeight + 2 * margin) * rows + (hasEncoders ? touchHeight : -2 * margin);
  }

  @override
  bool operator ==(Object other) =>
      other is Layout &&
      columns == other.columns &&
      rows == other.rows &&
      keyWidth == other.keyWidth &&
      keyHeight == other.keyHeight &&
      encoders == other.encoders &&
      touchWidth == other.touchWidth &&
      touchHeight == other.touchHeight &&
      margin == other.margin &&
      cornerRadius == other.cornerRadius;

  @override
  int get hashCode =>
      Object.hash(columns, rows, keyWidth, keyHeight, encoders, touchWidth, touchHeight, margin, cornerRadius);
}

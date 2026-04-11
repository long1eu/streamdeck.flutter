import 'dart:math';

import 'package:flutter/painting.dart';
import 'package:streamdeck_client/src/connection.dart';

/// Physical layout for a Stream Deck device.
///
/// Use [Layout.forDevice] to get the layout for a specific
/// device type, or create a custom layout manually.
class Layout {
  const Layout({
    required this.cols,
    required this.rows,
    required this.key,
    this.encoders = 0,
    this.touch = Size.zero,
    this.margin = const EdgeInsets.all(16),
    BorderRadius? borderRadius,
  }) : borderRadius = const BorderRadius.all(Radius.circular(8));

  /// Creates a layout from a connected device's reported data.
  ///
  /// Uses the device's actual grid size (columns × rows) and looks
  /// up key pixel size and encoder info from the device type.
  static Layout? fromDevice(DeviceData device) {
    final defaults = Layout.forDevice(device.type);
    if (defaults == null) return null;
    return Layout(
      key: defaults.key,
      cols: device.size.columns,
      rows: device.size.rows,
      margin: defaults.margin,
      borderRadius: defaults.borderRadius,
      encoders: defaults.encoders,
      touch: defaults.touch,
    );
  }

  /// Creates a layout for the given [DeviceType].
  ///
  /// Throws [UnsupportedError] for unsupported devices (Corsair GKeys,
  /// Corsair Voyager, SCUF Controller, Stream Deck Pedal).
  static Layout? forDevice(DeviceType type) {
    return switch (type) {
      DeviceType.streamDeck => const Layout(cols: 5, rows: 3, key: Size.square(72)),
      DeviceType.streamDeckMini => const Layout(cols: 3, rows: 2, key: Size.square(80)),
      DeviceType.streamDeckXL => const Layout(cols: 8, rows: 4, key: Size.square(96)),
      DeviceType.streamDeckMobile => const Layout(cols: 8, rows: 8, key: Size.square(72)),
      DeviceType.streamDeckPlus => Layout.sdPlus(),
      DeviceType.streamDeckNeo => const Layout(cols: 4, rows: 2, key: Size.square(72)),
      DeviceType.streamDeckStudio => const Layout(cols: 8, rows: 4, key: Size.square(96), encoders: 2),
      DeviceType.virtualStreamDeck => const Layout(cols: 5, rows: 3, key: Size.square(72)),
      DeviceType.galleon100SD => const Layout(
        cols: 3,
        rows: 4,
        key: Size.square(72),
        encoders: 2,
        touch: Size(200, 100),
      ),
      DeviceType.streamDeckPlusXL => const Layout(
        cols: 9,
        rows: 4,
        key: Size(92, 92),
        encoders: 6,
        touch: Size(200, 100),
      ),
      _ => null,
    };
  }

  /// Stream Deck + layout: 4×2 keys at 118px, 4 encoder strips.
  Layout.sdPlus()
    : cols = 4,
      rows = 2,
      key = Size.square(118),
      encoders = 4,
      touch = Size(200, 100),
      margin = EdgeInsets.all(16),
      borderRadius = BorderRadius.circular(8);

  final int cols;
  final int rows;
  final Size key;
  final EdgeInsets margin;
  final BorderRadius borderRadius;
  final Size touch;
  final int encoders;

  bool get hasEncoders => encoders > 0;

  /// Packed canvas width including margins and gaps.
  double get width {
    final keySize = margin.inflateSize(key);
    final keyWidth = cols * keySize.width;
    final encodersSize = margin.inflateSize(Size.fromWidth(touch.width * encoders));
    return max(keyWidth, encodersSize.width);
  }

  /// Packed canvas height including margins and gaps, with dials below.
  double get height {
    final keySize = margin.inflateSize(key);
    return keySize.height * rows + (hasEncoders ? touch.height : -margin.vertical);
  }

  @override
  bool operator ==(Object other) =>
      other is Layout &&
      cols == other.cols &&
      rows == other.rows &&
      key == other.key &&
      encoders == other.encoders &&
      touch == other.touch &&
      margin == other.margin &&
      borderRadius == other.borderRadius;

  @override
  int get hashCode => Object.hash(cols, rows, key, encoders, touch, margin, borderRadius);
}

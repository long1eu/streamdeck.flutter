import 'dart:ui' as ui;

import 'package:flutter/material.dart';

const List<Color> _auroraColors = [
  Color(0xFF00FFA3), // green
  Color(0xFF00D2FF), // cyan
  Color(0xFF3A7BFF), // blue
  Color(0xFF9B5CFF), // violet
  Color(0xFFFF5CC8), // pink
  Color(0xFF00FFA3), // loop back to green
];

/// Flowing colour bands across the whole device, painted in world space so
/// every tile's slice lines up into one panning image. Use with `PanoramaAction`.
class AuroraPainter extends CustomPainter {
  AuroraPainter({required this.tileRect, required this.worldSize, required this.ms});

  final Rect tileRect;
  final Size worldSize;
  final double ms;

  static const _stops = [0.0, 0.2, 0.4, 0.6, 0.8, 1.0];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    canvas.scale(size.width / tileRect.width, size.height / tileRect.height);
    canvas.translate(-tileRect.left, -tileRect.top); // tile's world window

    final w = worldSize.width;
    final h = worldSize.height;

    // Wide bands so each key is nearly a solid colour that flows tile-to-tile;
    // scrolls one period across the device every 8s.
    final period = w * 1.5;
    final dx = (ms / 8000.0 * period) % period;
    final bands = ui.Gradient.linear(Offset(-dx, 0), Offset(period - dx, 0), _auroraColors, _stops, TileMode.repeated);
    canvas.drawRect(Offset.zero & worldSize, Paint()..shader = bands);

    // Subtle vertical depth: darken the panel's top and bottom edges.
    final vignette = ui.Gradient.linear(
      Offset(0, 0),
      Offset(0, h),
      const [Colors.black54, Colors.transparent, Colors.transparent, Colors.black54],
      const [0.0, 0.25, 0.75, 1.0],
    );
    canvas.drawRect(Offset.zero & worldSize, Paint()..shader = vignette);
  }

  @override
  bool shouldRepaint(AuroraPainter old) => old.ms != ms || old.tileRect != tileRect || old.worldSize != worldSize;
}

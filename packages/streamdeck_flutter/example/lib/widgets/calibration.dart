import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A device-wide calibration pattern for checking panorama alignment and
/// proportions. Painted in world space, so:
///  • grid lines that run continuously across tile boundaries → alignment is right;
///  • concentric rings that stay perfectly round → proportions/aspect are right.
/// A rotating radar sweep makes it live and traces the rings. Use with `PanoramaAction`.
///
/// Kept deliberately sparse — a bright grid plus rings — so the two checks read
/// clearly at a single key's size instead of tangling into noise.
class CalibrationPainter extends CustomPainter {
  CalibrationPainter({required this.tileRect, required this.worldSize, required this.ms});

  final Rect tileRect;
  final Size worldSize;
  final double ms;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF0A0C10)); // tile-local bg
    canvas.scale(size.width / tileRect.width, size.height / tileRect.height);
    canvas.translate(-tileRect.left, -tileRect.top); // tile's world window

    final w = worldSize.width;
    final h = worldSize.height;
    final center = Offset(w / 2, h / 2);
    final step = w / 16; // grid + ring spacing

    // Grid — should be continuous across tile seams. Drawn bright, since
    // line continuity is the clearest alignment signal.
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..strokeWidth = 1;
    for (var x = 0.0; x <= w + 0.5; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), grid);
    }
    for (var y = 0.0; y <= h + 0.5; y += step) {
      canvas.drawLine(Offset(0, y), Offset(w, y), grid);
    }

    // Concentric rings — should stay round if proportions are correct.
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = const Color(0xFF00E0FF).withValues(alpha: 0.7);
    for (var r = step; r < worldSize.longestSide / 2; r += step) {
      canvas.drawCircle(center, r, ring);
    }

    // Rotating radar sweep — confirms it's live and traces the rings.
    final angle = (ms / 4000.0) * 2 * math.pi;
    final reach = worldSize.longestSide / 2;
    canvas.drawLine(
      center,
      center + Offset(math.cos(angle), math.sin(angle)) * reach,
      Paint()
        ..color = const Color(0xFF00E0FF)
        ..strokeWidth = 2,
    );

    // Bright border at the world edge.
    canvas.drawRect(
      Offset.zero & worldSize,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0xFFFF3DAE),
    );

    // Centre dot.
    canvas.drawCircle(center, 3, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(CalibrationPainter old) => old.ms != ms || old.tileRect != tileRect || old.worldSize != worldSize;
}

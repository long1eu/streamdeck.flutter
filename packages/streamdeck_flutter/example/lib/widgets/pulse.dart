import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A device-wide pulse: concentric rings expand from the panel's centre and
/// sweep outward across every tile, with a breathing core at the middle —
/// the example's per-tile pulse, scaled up to the whole device. Painted in
/// world space so each tile shows its slice. Use with `PanoramaAction`.
class PulsePainter extends CustomPainter {
  PulsePainter({required this.tileRect, required this.worldSize, required this.ms});

  final Rect tileRect;
  final Size worldSize;
  final double ms;

  static const Color _color = Color(0xFF00E0FF);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF05070C)); // tile-local bg
    canvas.scale(size.width / tileRect.width, size.height / tileRect.height);
    canvas.translate(-tileRect.left, -tileRect.top); // tile's world window

    final center = Offset(worldSize.width / 2, worldSize.height / 2);
    // Cap at half the panel's shorter side so rings stay full visible circles
    // (the panel is much wider than tall, so reaching the corners would only
    // show wide side-arcs).
    final maxR = worldSize.shortestSide / 2;
    final t = ms / 1000.0;

    // Three staggered rings, each growing 0→maxR and fading as it expands.
    const ringPeriod = 2.4; // seconds for a ring to reach the edge
    const rings = 3;
    for (var i = 0; i < rings; i++) {
      final p = ((t / ringPeriod) + i / rings) % 1.0;
      final alpha = ((1.0 - p) * 0.9).clamp(0.0, 1.0);
      canvas.drawCircle(
        center,
        p * maxR,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0 + (1 - p) * 6.0
          ..color = _color.withValues(alpha: alpha),
      );
    }

    // Breathing core.
    final coreR = maxR * (0.04 + 0.015 * math.sin(t * 2 * math.pi));
    canvas.drawCircle(
      center,
      coreR,
      Paint()
        ..shader = const RadialGradient(
          colors: [Colors.white, _color],
        ).createShader(Rect.fromCircle(center: center, radius: coreR)),
    );
  }

  @override
  bool shouldRepaint(PulsePainter old) => old.ms != ms || old.tileRect != tileRect || old.worldSize != worldSize;
}

import 'dart:math';

import 'package:flutter/material.dart';

class MeteorAnimation extends StatefulWidget {
  const MeteorAnimation({super.key, required this.color});

  final Color color;

  @override
  State<MeteorAnimation> createState() => _MeteorAnimationState();
}

class _MeteorAnimationState extends State<MeteorAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return CustomPaint(
          painter: _MeteorPainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _MeteorPainter extends CustomPainter {
  _MeteorPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 3 meteors at different phases
    for (var m = 0; m < 3; m++) {
      final phase = (progress + m * 0.33) % 1.0;
      final startX = w * (0.2 + m * 0.3);
      final x = startX + phase * w * 0.6;
      final y = phase * h * 1.2 - h * 0.1;

      // Trail
      const trailLen = 8;
      for (var i = trailLen; i >= 0; i--) {
        final frac = i / trailLen;
        final tx = x - frac * w * 0.15;
        final ty = y - frac * h * 0.15;
        final alpha = (1.0 - frac) * 0.5 * (1.0 - phase * 0.5);
        final r = (3.0 - frac * 2.5).clamp(0.5, 3.0);
        final paint = Paint()..color = color.withValues(alpha: alpha.clamp(0.0, 1.0));
        canvas.drawCircle(Offset(tx, ty), r, paint);
      }

      // Head
      final headPaint = Paint()
        ..shader = RadialGradient(
          colors: [Colors.white, color],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: 4));
      canvas.drawCircle(Offset(x, y), 3.5, headPaint);
    }

    // Ambient stars
    final starPaint = Paint()..color = Colors.white.withValues(alpha: 0.3);
    final rng = Random(42);
    for (var i = 0; i < 12; i++) {
      final sx = rng.nextDouble() * w;
      final sy = rng.nextDouble() * h;
      final twinkle = 0.2 + 0.8 * ((sin(progress * 2 * pi + i * 1.7) + 1) / 2);
      starPaint.color = Colors.white.withValues(alpha: 0.15 * twinkle);
      canvas.drawCircle(Offset(sx, sy), 1.5, starPaint);
    }
  }

  @override
  bool shouldRepaint(_MeteorPainter old) => old.progress != progress || old.color != color;
}

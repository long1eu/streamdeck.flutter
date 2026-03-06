import 'dart:math';

import 'package:flutter/material.dart';

class DemoAnimationKey extends StatefulWidget {
  const DemoAnimationKey({super.key, required this.color});

  final Color color;

  @override
  State<DemoAnimationKey> createState() => _DemoAnimationKeyState();
}

class _DemoAnimationKeyState extends State<DemoAnimationKey> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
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
          painter: _OrbPainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _OrbPainter extends CustomPainter {
  _OrbPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final maxRadius = size.shortestSide * 0.35;
    final angle = progress * 2 * pi;

    // Orbiting dot
    final orbitRadius = maxRadius * 0.6;
    final dotX = cx + cos(angle) * orbitRadius;
    final dotY = cy + sin(angle) * orbitRadius;

    // Pulsing center
    final pulse = 0.6 + 0.4 * sin(angle * 2);
    final centerRadius = maxRadius * 0.3 * pulse;

    // Background glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.3 * pulse),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: maxRadius));
    canvas.drawCircle(Offset(cx, cy), maxRadius, glowPaint);

    // Trail dots
    final trailPaint = Paint();
    for (var i = 5; i >= 1; i--) {
      final trailAngle = angle - i * 0.15;
      final tx = cx + cos(trailAngle) * orbitRadius;
      final ty = cy + sin(trailAngle) * orbitRadius;
      final alpha = (1.0 - i * 0.18).clamp(0.0, 1.0);
      trailPaint.color = color.withValues(alpha: alpha * 0.5);
      canvas.drawCircle(Offset(tx, ty), maxRadius * 0.08, trailPaint);
    }

    // Center orb
    final centerPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.white, color],
        stops: const [0.0, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: centerRadius));
    canvas.drawCircle(Offset(cx, cy), centerRadius, centerPaint);

    // Orbiting dot
    final dotPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.white, color],
        stops: const [0.2, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(dotX, dotY), radius: maxRadius * 0.12));
    canvas.drawCircle(Offset(dotX, dotY), maxRadius * 0.12, dotPaint);
  }

  @override
  bool shouldRepaint(_OrbPainter old) => old.progress != progress || old.color != color;
}

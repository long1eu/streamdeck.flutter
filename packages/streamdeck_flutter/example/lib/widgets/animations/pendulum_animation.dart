import 'dart:math';

import 'package:flutter/material.dart';

class PendulumAnimation extends StatefulWidget {
  const PendulumAnimation({super.key, required this.color});

  final Color color;

  @override
  State<PendulumAnimation> createState() => _PendulumAnimationState();
}

class _PendulumAnimationState extends State<PendulumAnimation> with SingleTickerProviderStateMixin {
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
          painter: _PendulumPainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _PendulumPainter extends CustomPainter {
  _PendulumPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final pivotY = size.height * 0.12;
    final armLen = size.height * 0.55;
    final t = progress * 2 * pi;
    final swing = sin(t) * 0.7;

    final bobX = cx + sin(swing) * armLen;
    final bobY = pivotY + cos(swing) * armLen;

    // Pivot
    final pivotPaint = Paint()..color = Colors.white.withValues(alpha: 0.5);
    canvas.drawCircle(Offset(cx, pivotY), 3, pivotPaint);

    // Arm
    final armPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(cx, pivotY), Offset(bobX, bobY), armPaint);

    // Motion blur trail
    final trailPaint = Paint();
    for (var i = 4; i >= 1; i--) {
      final pastT = (progress - i * 0.02) * 2 * pi;
      final pastSwing = sin(pastT) * 0.7;
      final tx = cx + sin(pastSwing) * armLen;
      final ty = pivotY + cos(pastSwing) * armLen;
      trailPaint.color = color.withValues(alpha: (0.15 - i * 0.03).clamp(0.0, 1.0));
      canvas.drawCircle(Offset(tx, ty), 8, trailPaint);
    }

    // Bob glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [color.withValues(alpha: 0.3), color.withValues(alpha: 0.0)],
      ).createShader(Rect.fromCircle(center: Offset(bobX, bobY), radius: 20));
    canvas.drawCircle(Offset(bobX, bobY), 20, glowPaint);

    // Bob
    final bobPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3),
        colors: [Colors.white, color],
      ).createShader(Rect.fromCircle(center: Offset(bobX, bobY), radius: 10));
    canvas.drawCircle(Offset(bobX, bobY), 10, bobPaint);
  }

  @override
  bool shouldRepaint(_PendulumPainter old) => old.progress != progress || old.color != color;
}

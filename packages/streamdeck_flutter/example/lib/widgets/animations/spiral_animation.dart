import 'dart:math';

import 'package:flutter/material.dart';

class SpiralAnimation extends StatefulWidget {
  const SpiralAnimation({super.key, required this.color, this.speed = 1.0});

  final Color color;
  final double speed;

  @override
  State<SpiralAnimation> createState() => _SpiralAnimationState();
}

class _SpiralAnimationState extends State<SpiralAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (5000 / widget.speed).round()),
    )..repeat();
  }

  @override
  void didUpdateWidget(SpiralAnimation old) {
    super.didUpdateWidget(old);
    if (old.speed != widget.speed) {
      _ctrl.duration = Duration(milliseconds: (5000 / widget.speed).round());
      _ctrl.repeat();
    }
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
          painter: _SpiralPainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _SpiralPainter extends CustomPainter {
  _SpiralPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final maxR = size.shortestSide * 0.4;
    final t = progress * 2 * pi;
    final dotPaint = Paint();

    const count = 40;
    for (var i = 0; i < count; i++) {
      final frac = i / count;
      final angle = frac * 4 * pi + t;
      final r = maxR * frac;
      final x = cx + cos(angle) * r;
      final y = cy + sin(angle) * r;

      final alpha = (0.3 + 0.7 * frac).clamp(0.0, 1.0);
      final dotR = 2.0 + 3.0 * frac;
      dotPaint.color = Color.lerp(Colors.white, color, frac)!.withValues(alpha: alpha);
      canvas.drawCircle(Offset(x, y), dotR, dotPaint);
    }

    // Center glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [color.withValues(alpha: 0.4), color.withValues(alpha: 0.0)],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: maxR * 0.3));
    canvas.drawCircle(Offset(cx, cy), maxR * 0.3, glowPaint);
  }

  @override
  bool shouldRepaint(_SpiralPainter old) => old.progress != progress || old.color != color;
}

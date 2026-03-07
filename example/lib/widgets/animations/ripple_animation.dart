import 'dart:math';

import 'package:flutter/material.dart';

class RippleAnimation extends StatefulWidget {
  const RippleAnimation({super.key, required this.color});

  final Color color;

  @override
  State<RippleAnimation> createState() => _RippleAnimationState();
}

class _RippleAnimationState extends State<RippleAnimation> with SingleTickerProviderStateMixin {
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
          painter: _RipplePainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _RipplePainter extends CustomPainter {
  _RipplePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final maxR = size.shortestSide * 0.45;

    const rings = 4;
    for (var i = 0; i < rings; i++) {
      final phase = (progress + i / rings) % 1.0;
      final r = maxR * phase;
      final alpha = (1.0 - phase) * 0.6;
      final paint = Paint()
        ..color = color.withValues(alpha: alpha.clamp(0.0, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0 * (1.0 - phase);
      canvas.drawCircle(Offset(cx, cy), r, paint);
    }

    // Center dot
    final pulse = 0.5 + 0.5 * sin(progress * 2 * pi);
    final dotPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.white, color],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: 6));
    canvas.drawCircle(Offset(cx, cy), 4 + 2 * pulse, dotPaint);
  }

  @override
  bool shouldRepaint(_RipplePainter old) => old.progress != progress || old.color != color;
}

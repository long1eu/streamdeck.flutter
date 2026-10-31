import 'dart:math';

import 'package:flutter/material.dart';

class PulseAnimation extends StatefulWidget {
  const PulseAnimation({super.key, required this.color, this.speed = 1.0});

  final Color color;
  final double speed;

  @override
  State<PulseAnimation> createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (2000 / widget.speed).round()),
    )..repeat();
  }

  @override
  void didUpdateWidget(PulseAnimation old) {
    super.didUpdateWidget(old);
    if (old.speed != widget.speed) {
      _ctrl.duration = Duration(milliseconds: (2000 / widget.speed).round());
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
          painter: _PulsePainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _PulsePainter extends CustomPainter {
  _PulsePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final maxR = size.shortestSide * 0.4;
    final t = progress * 2 * pi;

    for (var i = 0; i < 3; i++) {
      final phase = t - i * 0.8;
      final scale = (0.3 + 0.7 * ((sin(phase) + 1) / 2)).clamp(0.0, 1.0);
      final alpha = (1.0 - i * 0.3) * (0.4 + 0.6 * scale);
      final paint = Paint()
        ..color = color.withValues(alpha: alpha.clamp(0.0, 1.0))
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(cx, cy), maxR * scale, paint);
    }

    final coreScale = 0.15 + 0.1 * sin(t * 2);
    final corePaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.white, color],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: maxR * coreScale));
    canvas.drawCircle(Offset(cx, cy), maxR * coreScale, corePaint);
  }

  @override
  bool shouldRepaint(_PulsePainter old) => old.progress != progress || old.color != color;
}

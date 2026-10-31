import 'dart:math';

import 'package:flutter/material.dart';

class BounceAnimation extends StatefulWidget {
  const BounceAnimation({super.key, required this.color, this.speed = 1.0});

  final Color color;
  final double speed;

  @override
  State<BounceAnimation> createState() => _BounceAnimationState();
}

class _BounceAnimationState extends State<BounceAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (2500 / widget.speed).round()),
    )..repeat();
  }

  @override
  void didUpdateWidget(BounceAnimation old) {
    super.didUpdateWidget(old);
    if (old.speed != widget.speed) {
      _ctrl.duration = Duration(milliseconds: (2500 / widget.speed).round());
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
          painter: _BouncePainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _BouncePainter extends CustomPainter {
  _BouncePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.shortestSide * 0.12;
    final t = progress * 2 * pi;

    // Ball bounces in a Lissajous pattern
    final bx = cx + cos(t) * size.width * 0.3;
    final by = cy + sin(t * 2) * size.height * 0.25;

    // Shadow
    final shadowY = size.height * 0.82;
    final shadowScale = 1.0 - ((shadowY - by) / size.height).clamp(0.0, 0.5);
    final shadowPaint = Paint()..color = Colors.white.withValues(alpha: 0.1 * shadowScale);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(bx, shadowY), width: r * 2.5 * shadowScale, height: r * 0.5),
      shadowPaint,
    );

    // Trail
    final trailPaint = Paint();
    for (var i = 5; i >= 1; i--) {
      final tt = (progress - i * 0.03) * 2 * pi;
      final tx = cx + cos(tt) * size.width * 0.3;
      final ty = cy + sin(tt * 2) * size.height * 0.25;
      trailPaint.color = color.withValues(alpha: (0.15 - i * 0.025).clamp(0.0, 1.0));
      canvas.drawCircle(Offset(tx, ty), r * 0.6, trailPaint);
    }

    // Ball
    final ballPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3),
        colors: [Colors.white, color, color.withValues(alpha: 0.6)],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(bx, by), radius: r));
    canvas.drawCircle(Offset(bx, by), r, ballPaint);
  }

  @override
  bool shouldRepaint(_BouncePainter old) => old.progress != progress || old.color != color;
}

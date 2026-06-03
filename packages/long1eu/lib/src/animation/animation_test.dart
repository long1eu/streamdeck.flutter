import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

/// A continuously-animating action used to verify that ticker-driven
/// animation advances under headless rendering — a sweeping ring that
/// rotates every frame, so the tile changes constantly (constant sends).
class AnimationTestAction extends StatefulWidget {
  const AnimationTestAction({super.key});

  static const String actionId = 'animation-test';

  @override
  State<AnimationTestAction> createState() => _AnimationTestActionState();
}

class _AnimationTestActionState extends State<AnimationTestAction> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      builder: (context) => AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(painter: _RingPainter(_controller.value)),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF0A0A0A));

    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.36;
    final sweep = math.pi * 1.4;
    final start = t * 2 * math.pi;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      start,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(
          colors: [Color(0xFFFF00BF), Color(0xFFFF5722), Color(0xFF00CCFF), Color(0xFFFF00BF)],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );

    // A dot orbiting at the leading edge — obvious per-frame motion.
    final tip = center + Offset(math.cos(start + sweep), math.sin(start + sweep)) * radius;
    canvas.drawCircle(tip, 7, Paint()..color = Colors.white);

    final pct = (t * 100).toStringAsFixed(0).padLeft(2, '0');
    final tp = TextPainter(
      text: TextSpan(text: pct, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - tp.size.center(Offset.zero));
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.t != t;
}

import 'dart:math';

import 'package:flutter/material.dart';

class WaveAnimation extends StatefulWidget {
  const WaveAnimation({super.key, required this.color, this.speed = 1.0});

  final Color color;
  final double speed;

  @override
  State<WaveAnimation> createState() => _WaveAnimationState();
}

class _WaveAnimationState extends State<WaveAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (3000 / widget.speed).round()),
    )..repeat();
  }

  @override
  void didUpdateWidget(WaveAnimation old) {
    super.didUpdateWidget(old);
    if (old.speed != widget.speed) {
      _ctrl.duration = Duration(milliseconds: (3000 / widget.speed).round());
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
          painter: _WavePainter(progress: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final t = progress * 2 * pi;

    for (var layer = 2; layer >= 0; layer--) {
      final alpha = (0.3 + layer * 0.2).clamp(0.0, 1.0);
      final paint = Paint()
        ..color = color.withValues(alpha: alpha)
        ..style = PaintingStyle.fill;

      final path = Path()..moveTo(0, h);
      for (var x = 0.0; x <= w; x += 2) {
        final norm = x / w;
        final y =
            h * 0.5 + //
            sin(norm * 2 * pi + t + layer * 1.2) * h * 0.15 + //
            cos(norm * 3 * pi + t * 2 + layer) * h * 0.08;
        path.lineTo(x, y);
      }
      path.lineTo(w, h);
      path.close();
      canvas.drawPath(path, paint);
    }

    final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.8);
    for (var i = 0; i < 5; i++) {
      final x = (w * (i + 0.5) / 5);
      final y = h * 0.5 + sin(x / w * 2 * pi + t) * h * 0.15;
      canvas.drawCircle(Offset(x, y), 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.progress != progress || old.color != color;
}

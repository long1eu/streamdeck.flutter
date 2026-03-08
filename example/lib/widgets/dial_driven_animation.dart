import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

class DialDrivenAnimation extends StatefulWidget {
  const DialDrivenAnimation({super.key, required this.color});

  final Color color;

  @override
  State<DialDrivenAnimation> createState() => _DialDrivenAnimationState();
}

class _DialDrivenAnimationState extends State<DialDrivenAnimation>
    with SingleTickerProviderStateMixin {
  double _progress = 0.0;
  bool _autoPlay = false;
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..addListener(() {
        if (_autoPlay) {
          setState(() => _progress = _ctrl.value);
        }
      });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggleAutoPlay() {
    setState(() {
      _autoPlay = !_autoPlay;
      if (_autoPlay) {
        _ctrl.repeat();
      } else {
        _ctrl.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamDeckAction(
      animating: true,
      keypadChild: GestureDetector(
        onTap: _toggleAutoPlay,
        child: _AnimationCanvas(
          progress: _progress,
          color: widget.color,
          autoPlay: _autoPlay,
        ),
      ),
      encoderChild: Listener(
        onPointerSignal: (event) {
          if (event is PointerScrollEvent) {
            setState(() {
              _progress = (_progress + event.scrollDelta.dy / 400) % 1.0;
              if (_progress < 0) _progress += 1.0;
            });
          }
        },
        child: GestureDetector(
          onTap: _toggleAutoPlay,
          child: _AnimationCanvas(
            progress: _progress,
            color: widget.color,
            autoPlay: _autoPlay,
          ),
        ),
      ),
    );
  }
}

class _AnimationCanvas extends StatelessWidget {
  const _AnimationCanvas({
    required this.progress,
    required this.color,
    required this.autoPlay,
  });

  final double progress;
  final Color color;
  final bool autoPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: CustomPaint(
        painter: _DialAnimPainter(
          progress: progress,
          color: color,
          autoPlay: autoPlay,
        ),
      ),
    );
  }
}

class _DialAnimPainter extends CustomPainter {
  _DialAnimPainter({
    required this.progress,
    required this.color,
    required this.autoPlay,
  });

  final double progress;
  final Color color;
  final bool autoPlay;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final maxR = size.shortestSide * 0.4;
    final angle = progress * 2 * pi;

    // Background arc showing progress.
    final arcPaint = Paint()
      ..color = color.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = maxR * 0.15;
    canvas.drawCircle(Offset(cx, cy), maxR * 0.85, arcPaint);

    final progressPaint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = maxR * 0.15
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: maxR * 0.85),
      -pi / 2,
      progress * 2 * pi,
      false,
      progressPaint,
    );

    // Orbiting dots.
    for (var i = 0; i < 3; i++) {
      final dotAngle = angle + i * (2 * pi / 3);
      final orbitR = maxR * 0.55;
      final dx = cx + cos(dotAngle) * orbitR;
      final dy = cy + sin(dotAngle) * orbitR;
      final dotR = maxR * (0.08 + 0.04 * sin(angle * 2 + i));
      final alpha = (0.5 + 0.5 * cos(dotAngle - angle)).clamp(0.0, 1.0);

      final dotPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: alpha),
            color.withValues(alpha: alpha * 0.8),
          ],
        ).createShader(
          Rect.fromCircle(center: Offset(dx, dy), radius: dotR),
        );
      canvas.drawCircle(Offset(dx, dy), dotR, dotPaint);
    }

    // Center indicator.
    final centerR = maxR * 0.18;
    final centerPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white,
          autoPlay ? color : color.withValues(alpha: 0.5),
        ],
      ).createShader(
        Rect.fromCircle(center: Offset(cx, cy), radius: centerR),
      );
    canvas.drawCircle(Offset(cx, cy), centerR, centerPaint);

    // Play/pause icon in center.
    final iconPaint = Paint()..color = Colors.black.withValues(alpha: 0.7);
    if (autoPlay) {
      // Pause bars.
      final barW = centerR * 0.2;
      final barH = centerR * 0.7;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx - barW * 1.2, cy),
            width: barW,
            height: barH,
          ),
          Radius.circular(barW * 0.3),
        ),
        iconPaint,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx + barW * 1.2, cy),
            width: barW,
            height: barH,
          ),
          Radius.circular(barW * 0.3),
        ),
        iconPaint,
      );
    } else {
      // Play triangle.
      final triSize = centerR * 0.5;
      final path = Path()
        ..moveTo(cx - triSize * 0.4, cy - triSize)
        ..lineTo(cx + triSize * 0.8, cy)
        ..lineTo(cx - triSize * 0.4, cy + triSize)
        ..close();
      canvas.drawPath(path, iconPaint);
    }
  }

  @override
  bool shouldRepaint(_DialAnimPainter old) =>
      old.progress != progress ||
      old.color != color ||
      old.autoPlay != autoPlay;
}

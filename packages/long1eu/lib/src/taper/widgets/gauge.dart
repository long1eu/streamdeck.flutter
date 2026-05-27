import 'dart:math';

import 'package:flutter/material.dart';
import 'package:long1eu/src/taper/data/models/status.dart';

class Gauge extends StatelessWidget {
  const Gauge({super.key, required this.summary, this.color});

  final Summary summary;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final value = summary.remaining.toDouble();
    final max = summary.size.toDouble();
    final unit = summary.unit.label;
    final ratio = max > 0 ? (value / max).clamp(0.0, 1.0) : 0.0;

    Color arcColor;

    if (color != null) {
      arcColor = color!;
    } else {
      final colors = [Colors.red, Colors.orange, Colors.green, Colors.blue];
      final sequence = TweenSequence([
        for (var i = 0; i < colors.length - 1; i++)
          TweenSequenceItem(
            tween: ColorTween(begin: colors[i], end: colors[i + 1]),
            weight: 1.0,
          ),
      ]);
      arcColor = sequence.transform(ratio)!;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final s = min(constraints.maxWidth, constraints.maxHeight);
        final strokeWidth = s * 0.1;
        final fontSize = s * 0.14;

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: ratio),
          duration: const Duration(milliseconds: 750),
          curve: Curves.easeOutCubic,
          builder: (context, animatedRatio, child) {
            return CustomPaint(
              painter: _GaugePainter(
                ratio: animatedRatio,
                color: arcColor,
                strokeWidth: strokeWidth,
              ),
              child: child,
            );
          },
          child: FractionallySizedBox(
            widthFactor: 0.45,
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(top: s * 0.08),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${_formatValue(value)} $unit\n${summary.source.label}',
                    style: TextStyle(
                      color: arcColor,
                      fontSize: fontSize,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

String _formatValue(double value) {
  if (value >= 1000) {
    final k = value / 1000;
    return k == k.truncateToDouble()
        ? '${k.toInt()}k'
        : '${k.toStringAsFixed(1)}k';
  }
  return '${value.toInt()}';
}

class _GaugePainter extends CustomPainter {
  _GaugePainter({
    required this.ratio,
    required this.color,
    required this.strokeWidth,
  });

  final double ratio;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.52);
    final radius = min(size.width, size.height) * 0.43;
    const startAngle = pi * 0.8;
    const sweepTotal = pi * 1.4;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepTotal,
      false,
      Paint()
        ..color = Colors.white12
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    if (ratio > 0) {
      // Underneath glow layer (wide, blurred, translucent)
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepTotal * ratio,
        false,
        Paint()
          ..color = color.withAlpha(50)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth * 1.6
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0),
      );

      // Sharp foreground active layer
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepTotal * ratio,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_GaugePainter old) {
    return ratio != old.ratio || color != old.color;
  }
}

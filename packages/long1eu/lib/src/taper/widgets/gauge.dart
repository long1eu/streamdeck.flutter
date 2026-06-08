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

    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;
    final hintStyle = theme.textTheme.bodyMedium;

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
        final strokeWidth = s * 0.055; // slightly thicker for better panel visibility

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
                onSurfaceColor: theme.colorScheme.onSurface,
              ),
              child: child,
            );
          },
          child: FractionallySizedBox(
            widthFactor: 0.60, // slightly wider for better fit
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(top: s * 0.08),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${_formatValue(value)} $unit',
                      style: countStyle?.copyWith(color: arcColor, fontSize: s * 0.15, fontWeight: FontWeight.w500, letterSpacing: 0.5),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      summary.source.label.toUpperCase(),
                      style: hintStyle?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                        fontSize: s * 0.09,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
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
    return k == k.truncateToDouble() ? '${k.toInt()}k' : '${k.toStringAsFixed(1)}k';
  }
  return '${value.toInt()}';
}

class _GaugePainter extends CustomPainter {
  _GaugePainter({
    required this.ratio,
    required this.color,
    required this.strokeWidth,
    required this.onSurfaceColor,
  });

  final double ratio;
  final Color color;
  final double strokeWidth;
  final Color onSurfaceColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.52);
    final radius = min(size.width, size.height) * 0.43;
    const startAngle = pi * 0.8;
    const sweepTotal = pi * 1.4;

    // Track
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepTotal,
      false,
      Paint()
        ..color = onSurfaceColor.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    if (ratio > 0) {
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
    return ratio != old.ratio || color != old.color || strokeWidth != old.strokeWidth || onSurfaceColor != old.onSurfaceColor;
  }
}

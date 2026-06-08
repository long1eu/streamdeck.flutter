import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';

class DeskEditingDisplay extends StatelessWidget {
  const DeskEditingDisplay({super.key, required this.settings, required this.color});

  final DeskSettings settings;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: settings.target.toStringAsFixed(0),
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 36,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                  height: 1.0,
                ),
              ),
              TextSpan(
                text: ' cm',
                style: countStyle?.copyWith(
                  color: color,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 12,
            child: CustomPaint(
              painter: HeightBarPainter(
                settings: settings,
                min: 67,
                max: 130,
                color: color,
                onSurfaceColor: theme.colorScheme.onSurface,
                backgroundColor: theme.scaffoldBackgroundColor,
              ),
              size: const Size(double.infinity, 12),
            ),
          ),
        ),
      ],
    );
  }
}

class HeightBarPainter extends CustomPainter {
  HeightBarPainter({
    required this.settings,
    required this.min,
    required this.max,
    required this.color,
    required this.onSurfaceColor,
    required this.backgroundColor,
  });

  final DeskSettings settings;
  final double min;
  final double max;
  final Color color;
  final Color onSurfaceColor;
  final Color backgroundColor;

  double _x(double value, double width) => ((value - min) / (max - min)).clamp(0, 1) * width;

  @override
  void paint(Canvas canvas, Size size) {
    final barHeight = 6.0;
    final barRect = Rect.fromLTWH(0, (size.height - barHeight) / 2, size.width, barHeight);

    // Track
    canvas.drawRRect(
      RRect.fromRectAndRadius(barRect, const Radius.circular(3)),
      Paint()..color = onSurfaceColor.withValues(alpha: 0.12),
    );

    final targetX = _x(settings.target, size.width);
    // Filled track
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, (size.height - barHeight) / 2, targetX, barHeight),
        const Radius.circular(3),
      ),
      Paint()..color = color,
    );

    // Sit height marker
    final sitX = _x(settings.sitHeight, size.width);
    canvas.drawLine(
      Offset(sitX, -1),
      Offset(sitX, size.height + 1),
      Paint()
        ..color = const Color(0xFF34C759).withValues(alpha: 0.7) // Cupertino Green
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    // Stand height marker
    final standX = _x(settings.standHeight, size.width);
    canvas.drawLine(
      Offset(standX, -1),
      Offset(standX, size.height + 1),
      Paint()
        ..color = const Color(0xFFFF9500).withValues(alpha: 0.7) // Cupertino Orange
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    // Current height dot (drawn as a hollow ring cursor)
    if (settings.height != null) {
      final heightX = _x(settings.height!, size.width);
      canvas.drawCircle(
        Offset(heightX, size.height / 2),
        4.5,
        Paint()..color = onSurfaceColor.withValues(alpha: 0.5),
      );
      canvas.drawCircle(
        Offset(heightX, size.height / 2),
        2.5,
        Paint()..color = backgroundColor,
      );
    }

    // Target height thumb (active slider handle)
    // Shadow / Glow
    canvas.drawCircle(
      Offset(targetX, size.height / 2),
      8.0,
      Paint()..color = color.withValues(alpha: 0.25),
    );
    // Outer circle
    canvas.drawCircle(
      Offset(targetX, size.height / 2),
      5.5,
      Paint()..color = color,
    );
    // Inner core
    canvas.drawCircle(
      Offset(targetX, size.height / 2),
      2.0,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(HeightBarPainter old) {
    return settings != old.settings ||
        color != old.color ||
        onSurfaceColor != old.onSurfaceColor ||
        backgroundColor != old.backgroundColor;
  }
}

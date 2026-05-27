import 'package:flutter/material.dart';
import 'package:long1eu/src/desk/data/models/desk_settings.dart';

class DeskEditingDisplay extends StatelessWidget {
  const DeskEditingDisplay({
    super.key,
    required this.settings,
    required this.color,
  });

  final DeskSettings settings;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${settings.target.toStringAsFixed(0)} cm',
          style: const TextStyle(color: Colors.white, fontSize: 28),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 12,
          child: CustomPaint(
            painter: HeightBarPainter(
              settings: settings,
              min: 67,
              max: 130,
              color: color,
            ),
            size: const Size(double.infinity, 12),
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
  });

  final DeskSettings settings;
  final double min;
  final double max;
  final Color color;

  double _x(double value, double width) =>
      ((value - min) / (max - min)).clamp(0, 1) * width;

  @override
  void paint(Canvas canvas, Size size) {
    final barRect = Rect.fromLTWH(0, 2, size.width, size.height - 4);

    canvas.drawRRect(
      RRect.fromRectAndRadius(barRect, const Radius.circular(3)),
      Paint()..color = Colors.white12,
    );

    final targetX = _x(settings.target, size.width);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 2, targetX, size.height - 4),
        const Radius.circular(3),
      ),
      Paint()..color = color.withValues(alpha: 0.4),
    );

    final sitX = _x(settings.sitHeight, size.width);
    canvas.drawLine(
      Offset(sitX, 0),
      Offset(sitX, size.height),
      Paint()
        ..color = Colors.blue
        ..strokeWidth = 2,
    );

    final standX = _x(settings.standHeight, size.width);
    canvas.drawLine(
      Offset(standX, 0),
      Offset(standX, size.height),
      Paint()
        ..color = Colors.orange
        ..strokeWidth = 2,
    );

    final heightX = _x(settings.height!, size.width);
    canvas.drawCircle(
      Offset(heightX, size.height / 2),
      4,
      Paint()..color = Colors.white,
    );

    canvas.drawCircle(
      Offset(targetX, size.height / 2),
      4,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(HeightBarPainter old) {
    return settings != old.settings;
  }
}

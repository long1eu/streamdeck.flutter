import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/widgets/route_badge.dart';

class DisplayDosing extends StatelessWidget {
  const DisplayDosing({
    super.key,
    required this.dose,
    required this.unit,
    required this.label,
    required this.route,
    required this.color,
  });

  final double dose;
  final Unit unit;
  final String label;
  final Route route;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final unitLabel = unit.name
        .split('.')
        .last;
    final doseText = unit == Unit.ml
        ? dose.toStringAsFixed(1)
        : dose.truncateToDouble() == dose
        ? dose.toStringAsFixed(0)
        : dose.toStringAsFixed(1);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RouteBadge(route: route),
        const SizedBox(height: 8),
        Text(
          '$doseText $unitLabel',
          style: TextStyle(
            color: color,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            shadows: [
              Shadow(
                color: color.withAlpha(100),
                blurRadius: 10,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

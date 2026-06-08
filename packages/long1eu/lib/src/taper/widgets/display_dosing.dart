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
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;
    final hintStyle = theme.textTheme.bodyMedium;

    final unitLabel = unit.name.split('.').last;
    final doseText = unit == Unit.ml
        ? dose.toStringAsFixed(1)
        : dose.truncateToDouble() == dose
        ? dose.toStringAsFixed(0)
        : dose.toStringAsFixed(1);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RouteBadge(route: route, color: color),
        const SizedBox(height: 8),
        Text(
          '$doseText $unitLabel',
          style: countStyle?.copyWith(
            color: color,
            fontSize: 36,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: hintStyle?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/widgets/dose_split.dart';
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
    final unitLabel = unit.name.split('.').last;
    final doseText = unit == Unit.ml
        ? dose.toStringAsFixed(1)
        : dose.truncateToDouble() == dose
        ? dose.toStringAsFixed(0)
        : dose.toStringAsFixed(1);

    return DoseSplit(
      color: color,
      left: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$doseText $unitLabel',
              maxLines: 1,
              style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w500, letterSpacing: 0.5),
            ),
            if (label.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ],
        ),
      ),
      right: RouteBadge(route: route, color: color),
    );
  }
}

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/widgets/route_badge.dart';

class DisplayDaily extends StatelessWidget {
  const DisplayDaily({super.key, required this.summary, required this.route, required this.color});

  final Summary summary;
  final Route route;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countStyle = theme.textTheme.displayLarge;
    final hintStyle = theme.textTheme.bodyMedium;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RouteBadge(route: route, color: color),
        const SizedBox(height: 8),
        Text(
          '${summary.mg.today.toStringAsFixed(0)} mg',
          style: countStyle?.copyWith(
            color: color,
            fontSize: 36,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'rotate to dose',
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

import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/widgets/route_badge.dart';

class DisplayDaily extends StatelessWidget {
  const DisplayDaily({
    super.key,
    required this.summary,
    required this.route,
    required this.color,
  });

  final Summary summary;
  final Route route;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RouteBadge(route: route),
        const SizedBox(height: 8),
        Text(
          '${summary.mg.today.toStringAsFixed(0)} mg',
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
        const Text(
          'rotate to dose',
          style: TextStyle(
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

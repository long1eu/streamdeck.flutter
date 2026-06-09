import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';
import 'package:long1eu/src/taper/widgets/dose_split.dart';
import 'package:long1eu/src/taper/widgets/route_badge.dart';

/// The resting dose strip: today's total on the left, the route on the right.
class DisplayDaily extends StatelessWidget {
  const DisplayDaily({super.key, required this.summary, required this.route, required this.color});

  final Summary summary;
  final Route route;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DoseSplit(
      color: color,
      left: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${summary.mg.today.toStringAsFixed(0)} mg',
          maxLines: 1,
          style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w500, letterSpacing: 0.5),
        ),
      ),
      right: RouteBadge(route: route, color: color),
    );
  }
}

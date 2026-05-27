import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';

class RouteBadge extends StatelessWidget {
  const RouteBadge({super.key, required this.route, this.color});

  final Route route;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final routeColor =
        color ??
        switch (route) {
          Route.oral => Colors.orangeAccent,
          Route.iv => Colors.blueAccent,
          Route.im => Colors.greenAccent,
          Route.buf => Colors.purpleAccent,
        };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: routeColor.withAlpha(20),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: routeColor.withAlpha(100), width: 1.0),
      ),
      child: Text(
        route.label.toUpperCase(),
        style: TextStyle(
          color: routeColor,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

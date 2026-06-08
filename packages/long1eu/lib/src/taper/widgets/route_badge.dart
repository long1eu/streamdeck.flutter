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
          Route.oral => const Color(0xFFFF7043),
          Route.iv => const Color(0xFF4FC3F7),
          Route.im => const Color(0xFF80CBC4),
          Route.buf => const Color(0xFFCE93D8),
        };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
      decoration: BoxDecoration(
        border: Border.all(color: routeColor.withValues(alpha: 0.5), width: 1.0),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        route.label.toUpperCase(),
        style: TextStyle(
          color: routeColor,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

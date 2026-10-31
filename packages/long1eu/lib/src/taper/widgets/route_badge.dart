import 'package:flutter/material.dart' hide Route;
import 'package:long1eu/src/taper/data/models/status.dart';

/// Accent colour per administration route — used for the badge and, on the dose
/// dial, the whole tile so cycling the route visibly shifts the colour.
Color routeColor(Route route) => switch (route) {
  Route.oral => const Color(0xFFFF7043),
  Route.iv => const Color(0xFF4FC3F7),
  Route.im => const Color(0xFF80CBC4),
  Route.buf => const Color(0xFFCE93D8),
};

class RouteBadge extends StatelessWidget {
  const RouteBadge({super.key, required this.route, this.color});

  final Route route;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final badgeColor = color ?? routeColor(route);

    // Fixed frame so every route badge is the same size regardless of label
    // length (sized to the widest label, ORAL). FittedBox guards against a
    // label rendering wider than the frame.
    return Container(
      width: 63,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: badgeColor.withValues(alpha: 0.5), width: 1.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          route.label.toUpperCase(),
          style: TextStyle(
            color: badgeColor,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}

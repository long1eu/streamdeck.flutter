import 'package:flutter/material.dart';
import 'package:long1eu/src/widgets/liquid_glass.dart';

/// Frosted-glass backdrop shared by every taper tile. The per-source/mode
/// [glowColor] tints the glass color field.
class TaperBackground extends StatelessWidget {
  const TaperBackground({super.key, required this.child, this.glowColor});

  final Widget child;
  final Color? glowColor;

  @override
  Widget build(BuildContext context) {
    final accent = glowColor ?? const Color(0xFF5A7E71);
    final glow = Color.lerp(accent, Colors.black, 0.5)!;
    return LiquidGlass(
      style: defaultGlassStyle,
      accent: accent,
      glow: glow,
      contentPadding: const EdgeInsets.all(4),
      child: child,
    );
  }
}

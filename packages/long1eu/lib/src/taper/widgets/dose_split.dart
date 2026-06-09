import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' as lg;
import 'package:long1eu/src/widgets/liquid_glass.dart';

/// Two glass cells in one liquid layer (mirrors the AC OFF strip): [left] and
/// [right] each float in their own refracted cell over a faint [color] field.
class DoseSplit extends StatelessWidget {
  const DoseSplit({super.key, required this.left, required this.right, required this.color});

  final Widget left;
  final Widget right;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final style = defaultGlassStyle;
    return DecoratedBox(
      decoration: const BoxDecoration(color: Color(0xFF05070B)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-0.6, -0.4),
                radius: 1.2,
                colors: [color.withValues(alpha: 0.22), Colors.transparent],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: lg.LiquidGlassLayer(
              settings: style.settings,
              child: Row(
                children: [
                  _cell(left, style),
                  const SizedBox(width: 8),
                  _cell(right, style),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cell(Widget child, GlassStyle style) => Expanded(
    child: lg.LiquidGlass(
      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Center(child: child),
      ),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' as lg;

/// One frosted-glass look, mapped onto the real `liquid_glass_renderer` shader
/// settings plus how strong the per-action background color reads. Tuned to
/// stay legible at 72px keys and 200x100 dials.
class GlassStyle {
  const GlassStyle({
    required this.id,
    required this.label,
    required this.bgGlow,
    required this.thickness,
    required this.blur,
    required this.glassColor,
    required this.lightIntensity,
    required this.refractiveIndex,
    required this.chromaticAberration,
    required this.saturation,
    required this.margin,
    required this.radius,
  });

  final String id;
  final String label;

  /// Alpha of the background color blobs (accent + glow over near-black).
  final double bgGlow;

  final double thickness;
  final double blur;
  final Color glassColor;
  final double lightIntensity;
  final double refractiveIndex;
  final double chromaticAberration;
  final double saturation;

  final double margin;
  final double radius;

  lg.LiquidGlassSettings get settings => lg.LiquidGlassSettings(
    thickness: thickness,
    blur: blur,
    glassColor: glassColor,
    lightIntensity: lightIntensity,
    refractiveIndex: refractiveIndex,
    chromaticAberration: chromaticAberration,
    saturation: saturation,
  );
}

const _liquid = GlassStyle(
  id: 'liquid',
  label: 'Liquid Glass',
  bgGlow: 0.42,
  thickness: 14,
  blur: 3,
  glassColor: Color.fromARGB(14, 255, 255, 255),
  lightIntensity: 0.7,
  refractiveIndex: 1.25,
  chromaticAberration: 0.02,
  saturation: 1.4,
  margin: 6,
  radius: 22,
);

const _vivid = GlassStyle(
  id: 'vivid',
  label: 'Vivid',
  bgGlow: 0.7,
  thickness: 18,
  blur: 2,
  glassColor: Color.fromARGB(8, 255, 255, 255),
  lightIntensity: 0.6,
  refractiveIndex: 1.32,
  chromaticAberration: 0.045,
  saturation: 1.9,
  margin: 5,
  radius: 18,
);

const _smoky = GlassStyle(
  id: 'smoky',
  label: 'Smoky',
  bgGlow: 0.22,
  thickness: 12,
  blur: 5,
  glassColor: Color.fromARGB(70, 8, 10, 14),
  lightIntensity: 0.42,
  refractiveIndex: 1.2,
  chromaticAberration: 0.01,
  saturation: 1.2,
  margin: 5,
  radius: 16,
);

/// Selectable glass looks, keyed by the value stored in the `style` setting.
const Map<String, GlassStyle> kGlassStyles = {'liquid': _liquid, 'vivid': _vivid, 'smoky': _smoky};

const GlassStyle defaultGlassStyle = _liquid;

GlassStyle glassStyleFor(String id) => kGlassStyles[id] ?? defaultGlassStyle;

/// A frosted-glass tile: a soft per-action color field with a real
/// shader-refracted glass card floating on top (`liquid_glass_renderer`), and
/// [child] inside. The child paints on top of the glass (stays sharp) while the
/// glass refracts/blurs the color field behind it.
class LiquidGlass extends StatelessWidget {
  const LiquidGlass({
    super.key,
    required this.style,
    required this.accent,
    required this.glow,
    required this.child,
    this.contentPadding = const EdgeInsets.all(8),
  });

  final GlassStyle style;
  final Color accent;
  final Color glow;
  final Widget child;
  final EdgeInsets contentPadding;

  static const Color _base = Color(0xFF05070B);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(style.radius);
    return DecoratedBox(
      decoration: const BoxDecoration(color: _base),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Color field — two soft blobs of glow + accent over near-black.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-0.6, -0.75),
                radius: 1.25,
                colors: [glow.withValues(alpha: style.bgGlow), Colors.transparent],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.85, 0.95),
                radius: 1.1,
                colors: [accent.withValues(alpha: style.bgGlow * 0.75), Colors.transparent],
              ),
            ),
          ),
          // Shader-refracted glass card.
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.4), blurRadius: 14, offset: const Offset(0, 5)),
                ],
              ),
              child: lg.LiquidGlass.withOwnLayer(
                settings: style.settings,
                shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
                child: Padding(padding: contentPadding, child: child),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

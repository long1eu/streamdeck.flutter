import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' as lg;
import 'package:long1eu/src/air/data/ac_logic.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';
import 'package:long1eu/src/widgets/liquid_glass.dart';

/// Accent colour per HVAC mode — warm for heat, cool for cool, etc.
/// Aligned with the Plant Care theme palette or Cupertino palette.
Color acColor(String mode, {bool isDark = false, bool isCupertino = false}) {
  if (isCupertino) {
    if (isDark) {
      return switch (mode) {
        'cool' => const Color(0xFF0A84FF), // iOS Dark System Blue
        'heat' => const Color(0xFFFF9F0A), // iOS Dark System Orange
        'dry' => const Color(0xFFBF5AF2), // iOS Dark System Purple
        'fan_only' => const Color(0xFF64D2FF), // iOS Dark System Teal
        'auto' => const Color(0xFF30D158), // iOS Dark System Green
        _ => const Color(0xFF8E8E93),
      };
    } else {
      return switch (mode) {
        'cool' => const Color(0xFF007AFF), // iOS System Blue
        'heat' => const Color(0xFFFF9500), // iOS System Orange
        'dry' => const Color(0xFFAF52DE), // iOS System Purple
        'fan_only' => const Color(0xFF30B0C7), // iOS System Teal
        'auto' => const Color(0xFF34C759), // iOS System Green
        _ => const Color(0xFF8E8E93),
      };
    }
  }

  if (isDark) {
    return switch (mode) {
      'cool' => const Color(0xFF8EB59B), // Soft Mint Sage
      'heat' => const Color(0xFFDCA183), // Soft Terracotta Peach
      'dry' => const Color(0xFFDFC29D), // Soft Gold/Sand
      'fan_only' => const Color(0xFF9EC3B5), // Soft Mint
      'auto' => const Color(0xFF6BA885), // Soft Forest Green
      _ => const Color(0xFF819E8C),
    };
  } else {
    return switch (mode) {
      'cool' => const Color(0xFF4A6855), // Deep Sage
      'heat' => const Color(0xFF8C4F2B), // Terracotta
      'dry' => const Color(0xFF9E7E5A), // Soft Sand/Gold
      'fan_only' => const Color(0xFF5A7E71), // Mint Sage
      'auto' => const Color(0xFF3B5E49), // Forest Green
      _ => const Color(0xFF536A5B),
    };
  }
}

/// A secondary glow colour for gradients, per mode.
Color acGlow(String mode, {bool isDark = false, bool isCupertino = false}) {
  if (isCupertino) {
    if (isDark) {
      return switch (mode) {
        'cool' => const Color(0xFF002A54),
        'heat' => const Color(0xFF543500),
        _ => const Color(0xFF2C2C2E),
      };
    } else {
      return switch (mode) {
        'cool' => const Color(0xFFE5F1FF),
        'heat' => const Color(0xFFFFF2E0),
        _ => const Color(0xFFF2F2F7),
      };
    }
  }

  if (isDark) {
    return switch (mode) {
      'cool' => const Color(0xFF24332A),
      'heat' => const Color(0xFF3A281F),
      _ => const Color(0xFF2B332E),
    };
  } else {
    return switch (mode) {
      'cool' => const Color(0xFFDCECE1), // Soft Mint
      'heat' => const Color(0xFFF5E4DC), // Soft Peach
      'dry' => const Color(0xFFF0EBE1), // Cream
      'fan_only' => const Color(0xFFE4F0EC),
      'auto' => const Color(0xFFD8ECE0),
      _ => const Color(0xFFE8ECE9),
    };
  }
}

String modeLabel(String mode) => mode == 'fan_only' ? 'FAN' : mode.toUpperCase();

IconData modeIcon(String mode) => switch (mode) {
  'cool' => Icons.ac_unit,
  'heat' => Icons.whatshot,
  'dry' => Icons.water_drop,
  'fan_only' => Icons.air,
  'auto' => Icons.autorenew,
  _ => Icons.power_settings_new,
};

/// The encoder view: displays the AC status in Modern Glow style.
class AcStatus extends StatelessWidget {
  const AcStatus({super.key, required this.settings, required this.focus, required this.editing});

  final AcSettings settings;
  final AcFocus focus;
  final bool editing;

  @override
  Widget build(BuildContext context) {
    final current = settings.currentTemp;
    if (current == null) {
      return const _LoadingPlaceholder();
    }

    final style = glassStyleFor(settings.style);
    if (!settings.isOn && !editing) {
      return _OffState(current: current, style: style);
    }

    return _ModernStatus(settings: settings, focus: focus, style: style);
  }
}

class _LoadingPlaceholder extends StatelessWidget {
  const _LoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Text(
        '--',
        style: TextStyle(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.15),
          fontSize: 36,
          fontWeight: FontWeight.w200,
        ),
      ),
    );
  }
}

/// The dial-strip OFF layout: two glass cells in one liquid layer — a power
/// button on the left (touch turns the AC on, which expands to the full
/// status), and the current temperature on the right.
class _OffState extends StatelessWidget {
  const _OffState({required this.current, required this.style});

  final double current;
  final GlassStyle style;

  static const Color _on = Color(0xFFD3D8DF); // neutral — no color while off

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: Color(0xFF05070B)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.6, -0.4),
                radius: 1.2,
                colors: [Color(0x14FFFFFF), Colors.transparent],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: lg.LiquidGlassLayer(
              settings: style.settings,
              child: Row(
                children: [
                  Expanded(
                    child: lg.LiquidGlass(
                      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.power_settings_new, color: _on, size: 30),
                            const SizedBox(height: 3),
                            Text(
                              'ON',
                              style: TextStyle(
                                color: _on.withValues(alpha: 0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: lg.LiquidGlass(
                      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${current.toStringAsFixed(1)}°',
                              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w300, height: 1.0),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'now',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.5),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModernStatus extends StatelessWidget {
  const _ModernStatus({required this.settings, required this.focus, required this.style});

  final AcSettings settings;
  final AcFocus focus;
  final GlassStyle style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isCupertino = theme.primaryColor == const Color(0xFF007AFF) || theme.primaryColor == const Color(0xFF0A84FF);
    final current = settings.currentTemp!;
    final accent = acColor(settings.hvacMode, isDark: isDark, isCupertino: isCupertino);
    final glow = acGlow(settings.hvacMode, isDark: isDark, isCupertino: isCupertino);

    return DecoratedBox(
      decoration: const BoxDecoration(color: Color(0xFF05070B)),
      child: Stack(
        fit: StackFit.expand,
        children: [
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
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: lg.LiquidGlassLayer(
              settings: style.settings,
              child: Row(
                children: [
                  _cell(
                    _TemperatureRow(
                      current: current,
                      target: settings.targetTemp,
                      accent: accent,
                      glow: glow,
                      focused: focus == AcFocus.temp,
                    ),
                    style,
                  ),
                  const SizedBox(width: 8),
                  _cell(
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ModeChip(
                          icon: modeIcon(settings.hvacMode),
                          label: modeLabel(settings.hvacMode),
                          accent: accent,
                          glow: glow,
                          focused: focus == AcFocus.mode,
                        ),
                        const SizedBox(height: 6),
                        _ModeChip(
                          icon: Icons.toys,
                          label: settings.fan.toUpperCase(),
                          accent: accent,
                          glow: glow,
                          focused: focus == AcFocus.fan,
                        ),
                      ],
                    ),
                    style,
                  ),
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
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Center(child: FittedBox(fit: BoxFit.scaleDown, child: child)),
      ),
    ),
  );
}

class _TemperatureRow extends StatelessWidget {
  const _TemperatureRow({
    required this.current,
    required this.target,
    required this.accent,
    required this.glow,
    required this.focused,
  });

  final double current;
  final double target;
  final Color accent;
  final Color glow;
  final bool focused;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'now ${current.toStringAsFixed(1)}°',
          style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 12),
        ),
        const SizedBox(height: 1),
        _FocusWrapper(
          focused: focused,
          accent: accent,
          glow: glow,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                target.toStringAsFixed(1),
                style: TextStyle(
                  color: accent,
                  fontSize: 30,
                  fontWeight: FontWeight.w300,
                  height: 1.0,
                ),
              ),
              Text(
                '°',
                style: TextStyle(
                  color: accent.withValues(alpha: 0.7),
                  fontSize: 18,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.icon,
    required this.label,
    required this.accent,
    required this.glow,
    required this.focused,
  });

  final IconData icon;
  final String label;
  final Color accent;
  final Color glow;
  final bool focused;

  @override
  Widget build(BuildContext context) {
    return _FocusWrapper(
      focused: focused,
      accent: accent,
      glow: glow,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: focused ? accent : accent.withValues(alpha: 0.85), size: 18),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: focused ? accent : accent.withValues(alpha: 0.85),
              fontSize: 16,
              fontWeight: focused ? FontWeight.w700 : FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _FocusWrapper extends StatelessWidget {
  const _FocusWrapper({
    required this.focused,
    required this.accent,
    required this.glow,
    required this.child,
  });

  final bool focused;
  final Color accent;
  final Color glow;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!focused) {
      return Opacity(
        opacity: 0.8,
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), child: child),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: accent.withValues(alpha: 0.4), width: 1),
        color: glow.withValues(alpha: 0.5),
      ),
      child: child,
    );
  }
}

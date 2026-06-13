import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' as lg;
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
  const AcStatus({super.key, required this.settings});

  final AcSettings settings;

  @override
  Widget build(BuildContext context) {
    final current = settings.currentTemp;
    if (current == null) {
      return const _LoadingPlaceholder();
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isCupertino = theme.primaryColor == const Color(0xFF007AFF) || theme.primaryColor == const Color(0xFF0A84FF);
    
    final on = settings.isOn;
    final accent = on ? acColor(settings.hvacMode, isDark: isDark, isCupertino: isCupertino) : theme.colorScheme.onSurface.withValues(alpha: 0.25);
    final glow = on ? acGlow(settings.hvacMode, isDark: isDark, isCupertino: isCupertino) : theme.colorScheme.onSurface.withValues(alpha: 0.05);

    final style = glassStyleFor(settings.style);

    return DecoratedBox(
      decoration: const BoxDecoration(color: Color(0xFF05070B)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (on) ...[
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
          ],
          Padding(
            padding: EdgeInsets.all(style.margin),
            child: lg.LiquidGlassLayer(
              settings: style.settings,
              child: Row(
                children: [
                  // Left Card: Power & Temp
                  Expanded(
                    child: lg.LiquidGlass(
                      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.power_settings_new,
                                      color: on ? accent : Colors.white24,
                                      size: 15,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'now ${current.toStringAsFixed(0)}°',
                                      style: TextStyle(
                                        color: on ? Colors.white54 : Colors.white24,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      settings.targetTemp.toStringAsFixed(1),
                                      style: TextStyle(
                                        color: on ? accent : Colors.white38,
                                        fontSize: 26,
                                        fontWeight: FontWeight.w300,
                                        height: 1.0,
                                      ),
                                    ),
                                    Text(
                                      '°',
                                      style: TextStyle(
                                        color: on ? accent.withValues(alpha: 0.7) : Colors.white24,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Right Card: Mode & Fan
                  Expanded(
                    child: lg.LiquidGlass(
                      shape: lg.LiquidRoundedSuperellipse(borderRadius: style.radius),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      modeIcon(settings.hvacMode),
                                      color: on ? accent : Colors.white24,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      modeLabel(settings.hvacMode),
                                      style: TextStyle(
                                        color: on ? accent : Colors.white38,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.toys,
                                      color: on ? accent.withValues(alpha: 0.8) : Colors.white24,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      settings.fan.toUpperCase(),
                                      style: TextStyle(
                                        color: on ? accent.withValues(alpha: 0.8) : Colors.white38,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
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

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';
import 'package:long1eu/src/air/widgets/ac_status.dart';
import 'package:long1eu/src/widgets/liquid_glass.dart';

/// The keypad tile: a power toggle displaying the AC status in Modern Glow style.
class AcPowerKey extends StatelessWidget {
  const AcPowerKey({super.key, required this.settings});

  final AcSettings settings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isCupertino = theme.primaryColor == const Color(0xFF007AFF) || theme.primaryColor == const Color(0xFF0A84FF);
    final on = settings.isOn;
    final accent = on ? acColor(settings.hvacMode, isDark: isDark, isCupertino: isCupertino) : theme.colorScheme.onSurface.withValues(alpha: 0.25);
    final glow = on ? acGlow(settings.hvacMode, isDark: isDark, isCupertino: isCupertino) : theme.colorScheme.onSurface.withValues(alpha: 0.1);
    final current = settings.currentTemp;
    final style = glassStyleFor(settings.style);

    if (!on) {
      return _OffKey(style: style, current: current);
    }

    return _ModernKey(settings: settings, current: current, accent: accent, glow: glow, style: style);
  }
}

class _ModernKey extends StatelessWidget {
  const _ModernKey({
    required this.settings,
    required this.current,
    required this.accent,
    required this.glow,
    required this.style,
  });

  final AcSettings settings;
  final double? current;
  final Color accent;
  final Color glow;
  final GlassStyle style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LiquidGlass(
      style: style,
      accent: accent,
      glow: glow,
      contentPadding: EdgeInsets.zero,
      child: Stack(
        fit: StackFit.expand,
        alignment: Alignment.center,
        children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _TempArcPainter(
                  current: current,
                  target: settings.targetTemp,
                  accent: accent,
                  glow: glow,
                  minTemp: 16,
                  maxTemp: 30,
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 0),
                    child: current != null
                        ? Text(
                            '${current!.toStringAsFixed(0)}°',
                            style: TextStyle(
                              color: accent,
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                              height: 1.0,
                            ),
                          )
                        : Text(
                            '--',
                            style: TextStyle(
                              color: accent.withValues(alpha: 0.5),
                              fontSize: 30,
                              height: 1.0,
                            ),
                          ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(modeIcon(settings.hvacMode), color: accent.withValues(alpha: 0.8), size: 11),
                  const SizedBox(width: 2),
                  Text(
                    modeLabel(settings.hvacMode),
                    style: TextStyle(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }
}

/// The key OFF state: neutral (no color), a power glyph to invite a tap, and
/// the current room temperature below.
class _OffKey extends StatelessWidget {
  const _OffKey({required this.style, required this.current});

  final GlassStyle style;
  final double? current;

  static const Color _neutral = Color(0xFFD3D8DF);

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      style: style,
      accent: const Color(0xFF6B7686),
      glow: const Color(0xFF333B45),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.18), width: 1.2),
              ),
              child: Icon(Icons.power_settings_new, color: _neutral.withValues(alpha: 0.7), size: 22),
            ),
            const SizedBox(height: 5),
            Text(
              current != null ? '${current!.toStringAsFixed(1)}°' : '--',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 20,
                fontWeight: FontWeight.w300,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Draws a 180° arc gauge showing the target temperature position
/// within the min–max range, with the current position as a dot.
class _TempArcPainter extends CustomPainter {
  _TempArcPainter({
    required this.current,
    required this.target,
    required this.accent,
    required this.glow,
    required this.minTemp,
    required this.maxTemp,
  });

  final double? current;
  final double target;
  final Color accent;
  final Color glow;
  final double minTemp;
  final double maxTemp;

  double _fraction(double temp) => ((temp - minTemp) / (maxTemp - minTemp)).clamp(0, 1);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.67);
    final radius = size.width * 0.44;

    const startAngle = math.pi;
    const sweepAngle = math.pi;

    // Track (dim)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = accent.withValues(alpha: 0.1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );

    // Filled arc up to target
    final targetFrac = _fraction(target);
    final targetSweep = sweepAngle * targetFrac;

    final gradient = SweepGradient(
      startAngle: startAngle,
      endAngle: startAngle + sweepAngle,
      colors: [glow.withValues(alpha: 0.5), accent],
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      targetSweep,
      false,
      Paint()
        ..shader = gradient.createShader(Rect.fromCircle(center: center, radius: radius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );

    // Target dot
    final targetAngle = startAngle + targetSweep;
    final targetPos = Offset(
      center.dx + radius * math.cos(targetAngle),
      center.dy + radius * math.sin(targetAngle),
    );
    canvas.drawCircle(targetPos, 7, Paint()..color = accent.withValues(alpha: 0.3));
    canvas.drawCircle(targetPos, 4, Paint()..color = accent);

    // Current temperature dot (if available)
    if (current != null) {
      final currentFrac = _fraction(current!);
      final currentAngle = startAngle + sweepAngle * currentFrac;
      final currentPos = Offset(
        center.dx + radius * math.cos(currentAngle),
        center.dy + radius * math.sin(currentAngle),
      );
      canvas.drawCircle(currentPos, 3.5, Paint()..color = accent.withValues(alpha: 0.5));
    }
  }

  @override
  bool shouldRepaint(_TempArcPainter old) =>
      current != old.current || target != old.target || accent != old.accent;
}

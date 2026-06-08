import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';
import 'package:long1eu/src/air/widgets/ac_status.dart';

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

    if (!on) {
      return const _OffKey();
    }

    return _ModernKey(settings: settings, current: current, accent: accent, glow: glow);
  }
}

class _ModernKey extends StatelessWidget {
  const _ModernKey({
    required this.settings,
    required this.current,
    required this.accent,
    required this.glow,
  });

  final AcSettings settings;
  final double? current;
  final Color accent;
  final Color glow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.scaffoldBackgroundColor,
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.9,
            colors: [
              glow.withValues(alpha: 0.25),
              Colors.transparent,
            ],
          ),
        ),
        child: Stack(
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
      ),
    );
  }
}

class _OffKey extends StatelessWidget {
  const _OffKey();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.scaffoldBackgroundColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: theme.colorScheme.onSurface.withValues(alpha: 0.15), width: 1.0),
            ),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: theme.colorScheme.onSurface.withValues(alpha: 0.2), width: 1),
              ),
              child: Icon(Icons.power_settings_new, color: theme.colorScheme.onSurface.withValues(alpha: 0.55), size: 24),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'OFF',
            style: TextStyle(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.0,
              height: 1.0,
            ),
          ),
        ],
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

import 'package:flutter/material.dart';
import 'package:long1eu/src/air/data/ac_logic.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';

/// Accent colour per HVAC mode — warm for heat, cool for cool, etc.
Color acColor(String mode) => switch (mode) {
  'cool' => Colors.cyan,
  'heat' => Colors.deepOrange,
  'dry' => Colors.amber,
  'fan_only' => Colors.teal,
  'auto' => Colors.lightBlue,
  _ => Colors.white70,
};

String modeLabel(String mode) => mode == 'fan_only' ? 'FAN' : mode.toUpperCase();

/// The encoder view: current temperature, the editable target, mode and fan —
/// with the dial-focused field highlighted. Shows a dimmed OFF state when the
/// unit is off and not being edited.
class AcStatus extends StatelessWidget {
  const AcStatus({super.key, required this.settings, required this.focus, required this.editing});

  final AcSettings settings;
  final AcFocus focus;
  final bool editing;

  @override
  Widget build(BuildContext context) {
    final current = settings.currentTemp;
    if (current == null) {
      return const Text('--', style: TextStyle(color: Colors.white38, fontSize: 36));
    }

    if (!settings.isOn && !editing) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.power_settings_new, color: Colors.white24, size: 28),
          const Text('OFF', style: TextStyle(color: Colors.white38, fontSize: 22, fontWeight: FontWeight.bold)),
          Text('${current.toStringAsFixed(1)}° now', style: const TextStyle(color: Colors.white24, fontSize: 13)),
        ],
      );
    }

    final accent = acColor(settings.hvacMode);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('now ${current.toStringAsFixed(1)}°', style: const TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 2),
          _Field(
            focused: focus == AcFocus.temp,
            accent: accent,
            child: Text('${settings.targetTemp.toStringAsFixed(1)}°', style: TextStyle(color: accent, fontSize: 36)),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Field(
                focused: focus == AcFocus.mode,
                accent: accent,
                child: Text(
                  modeLabel(settings.hvacMode),
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              _Field(
                focused: focus == AcFocus.fan,
                accent: accent,
                child: Text(
                  'fan ${settings.fan.toUpperCase()}',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Outlines the dial-focused field; dims the rest.
class _Field extends StatelessWidget {
  const _Field({required this.focused, required this.accent, required this.child});

  final bool focused;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!focused) {
      return Opacity(opacity: 0.5, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), child: child));
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: accent, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: child,
    );
  }
}

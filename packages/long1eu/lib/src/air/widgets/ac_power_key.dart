import 'package:flutter/material.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';
import 'package:long1eu/src/air/widgets/ac_status.dart';

/// The keypad tile: a power glyph that toggles the unit. Tinted with the
/// current temperature and mode when on, dimmed when off.
class AcPowerKey extends StatelessWidget {
  const AcPowerKey({super.key, required this.settings});

  final AcSettings settings;

  @override
  Widget build(BuildContext context) {
    final on = settings.isOn;
    final accent = on ? acColor(settings.hvacMode) : Colors.white24;
    final current = settings.currentTemp;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.power_settings_new, color: accent, size: 38),
        const SizedBox(height: 4),
        if (on && current != null)
          Text('${current.toStringAsFixed(0)}°', style: TextStyle(color: accent, fontSize: 22, fontWeight: FontWeight.bold))
        else
          const Text('OFF', style: TextStyle(color: Colors.white38, fontSize: 18, fontWeight: FontWeight.bold)),
        if (on)
          Text(modeLabel(settings.hvacMode), style: const TextStyle(color: Colors.white54, fontSize: 13)),
      ],
    );
  }
}

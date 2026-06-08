import 'package:long1eu/src/air/data/models/ac_settings.dart';

/// Which field the dial currently edits. Push cycles through them in order.
enum AcFocus {
  temp,
  mode,
  fan;

  AcFocus get next => AcFocus.values[(index + 1) % AcFocus.values.length];
}

/// Capabilities read from the `climate` entity's attributes, with the
/// air_contidioner's known values as fallbacks so the action still works if an
/// attribute is missing.
class AcCapabilities {
  const AcCapabilities({
    required this.hvacModes,
    required this.fanModes,
    required this.minTemp,
    required this.maxTemp,
    required this.step,
  });

  final List<String> hvacModes;
  final List<String> fanModes;
  final double minTemp;
  final double maxTemp;
  final double step;

  static const fallback = AcCapabilities(
    hvacModes: ['off', 'auto', 'cool', 'dry', 'heat', 'fan_only'],
    fanModes: ['silent', 'low', 'medium', 'high', 'full', 'auto'],
    minTemp: 16,
    maxTemp: 30,
    step: 0.5,
  );

  /// The modes the dial cycles through — everything except `off` (power is its
  /// own gesture).
  List<String> get activeModes => hvacModes.where((m) => m != 'off').toList();

  factory AcCapabilities.fromAttributes(Map<String, dynamic> attrs) {
    List<String> strings(String key, List<String> fallback) {
      final value = attrs[key];
      if (value is List && value.isNotEmpty) {
        return value.map((e) => e.toString()).toList();
      }
      return fallback;
    }

    double number(String key, double fallback) {
      final value = attrs[key];
      return value is num ? value.toDouble() : fallback;
    }

    return AcCapabilities(
      hvacModes: strings('hvac_modes', fallback.hvacModes),
      fanModes: strings('fan_modes', fallback.fanModes),
      minTemp: number('min_temp', fallback.minTemp),
      maxTemp: number('max_temp', fallback.maxTemp),
      step: number('target_temp_step', fallback.step),
    );
  }
}

/// Target temperature after [ticks] dial steps, clamped to the device range and
/// snapped to the step grid.
double stepTemp(double current, int ticks, AcCapabilities caps) {
  final raw = current + ticks * caps.step;
  final clamped = raw.clamp(caps.minTemp, caps.maxTemp);
  final steps = (clamped / caps.step).round();
  return steps * caps.step;
}

/// The option [ticks] positions from [current] in [options], wrapping around.
/// Returns [current] unchanged if there are no options.
String cycleOption(List<String> options, String current, int ticks) {
  if (options.isEmpty) return current;
  final index = options.indexOf(current);
  final base = index < 0 ? 0 : index;
  final n = options.length;
  return options[((base + ticks) % n + n) % n];
}

/// Cycle the active HVAC mode (never lands on `off`). When currently off, start
/// from the last active mode so a turn nudges off the most recent setting.
String cycleMode(AcSettings s, int ticks, AcCapabilities caps) {
  final active = caps.activeModes;
  if (active.isEmpty) return s.hvacMode;
  final from = s.isOn ? s.hvacMode : (s.lastActiveMode ?? active.first);
  return cycleOption(active, from, ticks);
}

/// The HVAC mode to apply when toggling power: `off` if on, otherwise restore
/// the last active mode (or the first available one).
String togglePower(AcSettings s, AcCapabilities caps) {
  if (s.isOn) return 'off';
  final restore = s.lastActiveMode;
  if (restore != null && caps.activeModes.contains(restore)) return restore;
  return caps.activeModes.isNotEmpty ? caps.activeModes.first : 'off';
}

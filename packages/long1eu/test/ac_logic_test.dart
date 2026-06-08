import 'package:flutter_test/flutter_test.dart';
import 'package:long1eu/src/air/data/ac_logic.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';

void main() {
  const caps = AcCapabilities.fallback;

  group('AcFocus', () {
    test('next cycles temp -> mode -> fan -> temp', () {
      expect(AcFocus.temp.next, AcFocus.mode);
      expect(AcFocus.mode.next, AcFocus.fan);
      expect(AcFocus.fan.next, AcFocus.temp);
    });
  });

  group('stepTemp', () {
    test('steps by 0.5 per tick', () {
      expect(stepTemp(20, 1, caps), 20.5);
      expect(stepTemp(20, 2, caps), 21);
      expect(stepTemp(20, -1, caps), 19.5);
    });

    test('clamps to the device range', () {
      expect(stepTemp(30, 1, caps), 30);
      expect(stepTemp(16, -1, caps), 16);
    });

    test('snaps an off-grid value to the step grid', () {
      expect(stepTemp(20.3, 0, caps), 20.5);
    });
  });

  group('cycleOption', () {
    test('wraps forward and backward', () {
      const opts = ['a', 'b', 'c'];
      expect(cycleOption(opts, 'a', 1), 'b');
      expect(cycleOption(opts, 'c', 1), 'a');
      expect(cycleOption(opts, 'a', -1), 'c');
    });

    test('returns current when there are no options', () {
      expect(cycleOption(const [], 'x', 1), 'x');
    });

    test('treats an unknown current as the first option', () {
      expect(cycleOption(const ['a', 'b'], 'zzz', 1), 'b');
    });
  });

  group('cycleMode', () {
    test('never lands on off', () {
      // active = auto, cool, dry, heat, fan_only
      expect(cycleMode(const AcSettings(hvacMode: 'cool'), 1, caps), 'dry');
      expect(cycleMode(const AcSettings(hvacMode: 'fan_only'), 1, caps), 'auto');
    });

    test('when off, nudges off the last active mode', () {
      const s = AcSettings(hvacMode: 'off', lastActiveMode: 'heat');
      expect(cycleMode(s, 1, caps), 'fan_only');
    });

    test('when off with no history, starts from the first active mode', () {
      expect(cycleMode(const AcSettings(hvacMode: 'off'), 1, caps), 'cool');
    });
  });

  group('togglePower', () {
    test('on -> off', () {
      expect(togglePower(const AcSettings(hvacMode: 'cool'), caps), 'off');
    });

    test('off -> restore last active mode', () {
      expect(togglePower(const AcSettings(hvacMode: 'off', lastActiveMode: 'heat'), caps), 'heat');
    });

    test('off with no/invalid history -> first active mode', () {
      expect(togglePower(const AcSettings(hvacMode: 'off'), caps), 'auto');
      expect(togglePower(const AcSettings(hvacMode: 'off', lastActiveMode: 'bogus'), caps), 'auto');
    });
  });

  group('AcCapabilities.fromAttributes', () {
    test('reads provided attributes', () {
      final c = AcCapabilities.fromAttributes({
        'hvac_modes': ['off', 'cool'],
        'fan_modes': ['low', 'high'],
        'min_temp': 18,
        'max_temp': 28,
        'target_temp_step': 1,
      });
      expect(c.hvacModes, ['off', 'cool']);
      expect(c.activeModes, ['cool']);
      expect(c.fanModes, ['low', 'high']);
      expect(c.minTemp, 18);
      expect(c.maxTemp, 28);
      expect(c.step, 1);
    });

    test('falls back when attributes are missing', () {
      final c = AcCapabilities.fromAttributes({});
      expect(c.hvacModes, AcCapabilities.fallback.hvacModes);
      expect(c.fanModes, AcCapabilities.fallback.fanModes);
      expect(c.minTemp, 16);
      expect(c.maxTemp, 30);
      expect(c.step, 0.5);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:long1eu/src/air/data/models/ac_settings.dart';

void main() {
  group('AcSettings', () {
    test('isOn is derived from hvacMode', () {
      expect(const AcSettings(hvacMode: 'cool').isOn, isTrue);
      expect(const AcSettings(hvacMode: 'off').isOn, isFalse);
      expect(const AcSettings().isOn, isFalse); // default is off
    });

    test('JSON round-trips', () {
      const s = AcSettings(
        currentTemp: 21.5,
        targetTemp: 23,
        hvacMode: 'cool',
        fan: 'high',
        lastActiveMode: 'cool',
      );
      expect(AcSettings.fromJson(s.toJson()), s);
    });

    test('fromJson tolerates an empty map via defaults', () {
      const s = AcSettings();
      expect(AcSettings.fromJson(const {}), s);
    });
  });
}

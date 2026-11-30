import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter_example/widgets/tapper_settings.dart';

void main() {
  group('TapperSettings', () {
    group('fromJson / toJson', () {
      test('round-trips with all fields', () {
        final json = {
          'remaining': 42,
          'usedToday': 10,
          'lastDose': 5,
          'display': 'remaining',
          'statusUrl': 'https://example.com/status',
          'logUrl': 'https://example.com/log',
          'maxBackoffSeconds': 30,
          'maxDose': 50,
          'defaultDose': 10,
          'confirmThreshold': 40,
          'units': 'ml',
          'bgColor': '#1A1A2E',
          'barStartColorRemaining': '#00FF00',
          'barEndColorRemaining': '#FF0000',
          'barStartColorUsed': '#FFCC00',
          'barEndColorUsed': '#00CCFF',
          'doseStartColor': '#0000FF',
          'doseEndColor': '#000080',
        };
        final settings = TapperSettings.fromJson(json);
        expect(settings.remaining, 42);
        expect(settings.usedToday, 10);
        expect(settings.lastDose, 5);
        expect(settings.display, DisplayMode.remaining);
        expect(settings.statusUrl, 'https://example.com/status');
        expect(settings.logUrl, 'https://example.com/log');
        expect(settings.maxBackoffSeconds, 30);
        expect(settings.maxDose, 50);
        expect(settings.defaultDose, 10);
        expect(settings.confirmThreshold, 40);
        expect(settings.units, 'ml');
        expect(settings.bgColor, '#1A1A2E');
        expect(settings.barStartColorRemaining, '#00FF00');
        expect(settings.barEndColorRemaining, '#FF0000');
        expect(settings.barStartColorUsed, '#FFCC00');
        expect(settings.barEndColorUsed, '#00CCFF');
        expect(settings.doseStartColor, '#0000FF');
        expect(settings.doseEndColor, '#000080');
        expect(settings.toJson(), json);
      });

      test('uses defaults for missing fields', () {
        final settings = TapperSettings.fromJson({});
        expect(settings.remaining, 0);
        expect(settings.usedToday, 0);
        expect(settings.lastDose, 25);
        expect(settings.display, DisplayMode.remaining);
        expect(settings.statusUrl, 'https://example.com/taper/status');
        expect(settings.logUrl, 'https://example.com/taper/log');
        expect(settings.maxBackoffSeconds, 60);
        expect(settings.maxDose, 100);
        expect(settings.defaultDose, 25);
        expect(settings.confirmThreshold, 80);
        expect(settings.units, 'mg');
        expect(settings.bgColor, '#263238');
        expect(settings.barStartColorRemaining, '#FF00BF');
        expect(settings.barEndColorRemaining, '#FF5722');
        expect(settings.barStartColorUsed, '#FFCC00');
        expect(settings.barEndColorUsed, '#00CCFF');
        expect(settings.doseStartColor, '#42A5F5');
        expect(settings.doseEndColor, '#1565C0');
      });

      test('parses daily display mode', () {
        final settings = TapperSettings.fromJson({'display': 'daily'});
        expect(settings.display, DisplayMode.daily);
      });
    });

    group('displayValue', () {
      test('shows remaining when display is remaining', () {
        const settings = TapperSettings(remaining: 100, display: DisplayMode.remaining);
        expect(settings.displayValue, '100');
      });

      test('shows usedToday when display is daily', () {
        const settings = TapperSettings(usedToday: 7, display: DisplayMode.daily);
        expect(settings.displayValue, '7');
      });

      test('shows compact format when display is compact', () {
        const settings = TapperSettings(remaining: 100, usedToday: 7, display: DisplayMode.compact);
        expect(settings.displayValue, '7/100');
      });
    });

    group('copyWith', () {
      test('copies with new values', () {
        const original = TapperSettings(remaining: 50, usedToday: 3, lastDose: 10);
        final copy = original.copyWith(remaining: 40, lastDose: 20);
        expect(copy.remaining, 40);
        expect(copy.usedToday, 3);
        expect(copy.lastDose, 20);
      });
    });
  });

  group('DisplayMode', () {
    test('next toggles remaining to daily', () {
      expect(DisplayMode.remaining.next, DisplayMode.daily);
    });

    test('next toggles daily to compact', () {
      expect(DisplayMode.daily.next, DisplayMode.compact);
    });

    test('next toggles compact to remaining', () {
      expect(DisplayMode.compact.next, DisplayMode.remaining);
    });
  });
}

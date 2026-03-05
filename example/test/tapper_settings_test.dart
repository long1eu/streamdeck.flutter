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
        expect(settings.toJson(), json);
      });

      test('uses defaults for missing fields', () {
        final settings = TapperSettings.fromJson({});
        expect(settings.remaining, 0);
        expect(settings.usedToday, 0);
        expect(settings.lastDose, 25);
        expect(settings.display, DisplayMode.remaining);
        expect(settings.statusUrl, 'https://taper.long1.eu/status');
        expect(settings.logUrl, 'https://taper.long1.eu/log');
        expect(settings.maxBackoffSeconds, 60);
        expect(settings.maxDose, 100);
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

    test('next toggles daily to remaining', () {
      expect(DisplayMode.daily.next, DisplayMode.remaining);
    });
  });
}

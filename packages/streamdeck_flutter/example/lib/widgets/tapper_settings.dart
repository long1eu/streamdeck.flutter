import 'package:freezed_annotation/freezed_annotation.dart';

part 'tapper_settings.freezed.dart';
part 'tapper_settings.g.dart';

@freezed
sealed class TapperSettings with _$TapperSettings {
  const factory TapperSettings({
    @Default(0) int remaining,
    @Default(0) int usedToday,
    @Default(25) int lastDose,
    @Default(DisplayMode.remaining) DisplayMode display,
    @Default('https://example.com/taper/status') String statusUrl,
    @Default('https://example.com/taper/log') String logUrl,
    @Default(60) int maxBackoffSeconds,
    @Default(100) int maxDose,
    @Default(25) int defaultDose,
    @Default(80) int confirmThreshold,
    @Default('mg') String units,
    @Default('#263238') String bgColor,
    @Default('#FF00BF') String barStartColorRemaining,
    @Default('#FF5722') String barEndColorRemaining,
    @Default('#FFCC00') String barStartColorUsed,
    @Default('#00CCFF') String barEndColorUsed,
    @Default('#42A5F5') String doseStartColor,
    @Default('#1565C0') String doseEndColor,
  }) = _TapperSettings;

  factory TapperSettings.fromJson(Map<String, dynamic> json) => _$TapperSettingsFromJson(json);

  const TapperSettings._();

  String get displayValue => switch (display) {
    DisplayMode.remaining => '$remaining',
    DisplayMode.daily => '$usedToday',
    DisplayMode.compact => '$usedToday/$remaining',
  };
}

enum KeyDisplayMode {
  remaining,
  used;

  KeyDisplayMode get toggled => switch (this) {
    KeyDisplayMode.remaining => KeyDisplayMode.used,
    KeyDisplayMode.used => KeyDisplayMode.remaining,
  };

  factory KeyDisplayMode.fromState(int? state) => switch (state) {
    1 => KeyDisplayMode.used,
    _ => KeyDisplayMode.remaining,
  };
}

enum DisplayMode {
  remaining,
  daily,
  compact;

  DisplayMode get next {
    switch (this) {
      case DisplayMode.remaining:
        return DisplayMode.daily;
      case DisplayMode.daily:
        return DisplayMode.compact;
      case DisplayMode.compact:
        return DisplayMode.remaining;
    }
  }
}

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
    @Default('https://taper.long1.eu/status') String statusUrl,
    @Default('https://taper.long1.eu/log') String logUrl,
    @Default(60) int maxBackoffSeconds,
    @Default(100) int maxDose,
  }) = _TapperSettings;

  factory TapperSettings.fromJson(Map<String, dynamic> json) => _$TapperSettingsFromJson(json);

  const TapperSettings._();

  String get displayValue => switch (display) {
    DisplayMode.remaining => '$remaining',
    DisplayMode.daily => '$usedToday',
  };
}

enum DisplayMode {
  remaining,
  daily;

  DisplayMode get next {
    switch (this) {
      case DisplayMode.remaining:
        return DisplayMode.daily;
      case DisplayMode.daily:
        return DisplayMode.remaining;
    }
  }
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'ac_settings.freezed.dart';
part 'ac_settings.g.dart';

/// Last-known air-conditioner state, persisted via Stream Deck settings so the
/// tile shows something the instant it mounts, before Home Assistant connects.
@freezed
sealed class AcSettings with _$AcSettings {
  const factory AcSettings({
    double? currentTemp,
    @Default(20) double targetTemp,
    @Default('off') String hvacMode,
    @Default('auto') String fan,
    String? lastActiveMode,
    @Default('liquid') String style,
  }) = _AcSettings;

  const AcSettings._();

  factory AcSettings.fromJson(Map<String, dynamic> json) => _$AcSettingsFromJson(json);

  bool get isOn => hvacMode != 'off';
}

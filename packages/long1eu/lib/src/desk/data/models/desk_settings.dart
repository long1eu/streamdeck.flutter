import 'package:freezed_annotation/freezed_annotation.dart';

part 'desk_settings.freezed.dart';
part 'desk_settings.g.dart';

@freezed
sealed class DeskSettings with _$DeskSettings {
  const factory DeskSettings({
    double? height,
    @Default(80) double target,
    @Default(80) double sitHeight,
    @Default(120) double standHeight,
  }) = _DeskSettings;

  factory DeskSettings.fromJson(Map<String, dynamic> json) =>
      _$DeskSettingsFromJson(json);
}

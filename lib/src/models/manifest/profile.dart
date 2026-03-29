part of '../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestProfile with _$ManifestProfile {
  const factory ManifestProfile({
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'DeviceType') required int deviceType,
    @JsonKey(name: 'Readonly') @Default(false) bool readonly,
    @JsonKey(name: 'DontAutoSwitchWhenInstalled') @Default(false) bool dontAutoSwitchWhenInstalled,
  }) = _ManifestProfile;

  factory ManifestProfile.fromJson(Map<String, dynamic> json) => _$ManifestProfileFromJson(json);
}

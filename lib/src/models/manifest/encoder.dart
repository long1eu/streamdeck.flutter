part of '../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestEncoder with _$ManifestEncoder {
  const factory ManifestEncoder({
    @JsonKey(name: 'layout') @Default('assets/layouts/canvas.json') String layout,
    @JsonKey(name: 'background') String? background,
    @JsonKey(name: 'Icon') String? icon,
    @JsonKey(name: 'StackColor') String? stackColor,
    @JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? triggerDescription,
  }) = _ManifestEncoder;

  factory ManifestEncoder.fromJson(Map<String, dynamic> json) => _$ManifestEncoderFromJson(json);
}

@freezed
sealed class ManifestTriggerDescription with _$ManifestTriggerDescription {
  const factory ManifestTriggerDescription({
    @JsonKey(name: 'Rotate') String? rotate,
    @JsonKey(name: 'Push') String? push,
    @JsonKey(name: 'Touch') String? touch,
    @JsonKey(name: 'LongTouch') String? longTouch,
  }) = _ManifestTriggerDescription;

  factory ManifestTriggerDescription.fromJson(Map<String, dynamic> json) => _$ManifestTriggerDescriptionFromJson(json);
}

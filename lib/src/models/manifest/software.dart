part of '../../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestSoftware with _$ManifestSoftware {
  const factory ManifestSoftware({@JsonKey(name: 'MinimumVersion') String? minimumVersion}) = _ManifestSoftware;

  factory ManifestSoftware.fromJson(Map<String, dynamic> json) => _$ManifestSoftwareFromJson(json);
}

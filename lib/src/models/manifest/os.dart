part of '../../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestOS with _$ManifestOS {
  const factory ManifestOS({
    @JsonKey(name: 'Platform') required String platform,
    @JsonKey(name: 'MinimumVersion') required String minimumVersion,
  }) = _ManifestOS;

  factory ManifestOS.fromJson(Map<String, dynamic> json) => _$ManifestOSFromJson(json);
}

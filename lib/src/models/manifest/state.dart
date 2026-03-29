part of '../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestState with _$ManifestState {
  const factory ManifestState({
    @JsonKey(name: 'Image') required String image,
    @JsonKey(name: 'MultiActionImage') String? multiActionImage,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Title') String? title,
    @JsonKey(name: 'ShowTitle') String? showTitle,
    @JsonKey(name: 'TitleColor') String? titleColor,
    @JsonKey(name: 'TitleAlignment') String? titleAlignment,
    @JsonKey(name: 'FontFamily') String? fontFamily,
    @JsonKey(name: 'FontStyle') String? fontStyle,
    @JsonKey(name: 'FontSize') String? fontSize,
    @JsonKey(name: 'FontUnderline') @Default(false) bool fontUnderline,
    @JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? builder,
  }) = _ManifestState;

  factory ManifestState.fromJson(Map<String, dynamic> json) => _$ManifestStateFromJson(json);
}

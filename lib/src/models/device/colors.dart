part of '../../../../streamdeck_flutter.dart';

@freezed
sealed class DeviceColors with _$DeviceColors {
  const factory DeviceColors({
    String? buttonMouseOverBackgroundColor,
    String? buttonPressedBackgroundColor,
    String? buttonPressedBorderColor,
    String? buttonPressedTextColor,
    String? highlightColor,
  }) = _DeviceColors;

  factory DeviceColors.fromJson(Map<String, dynamic> json) => _$DeviceColorsFromJson(json);
}

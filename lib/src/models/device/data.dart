part of '../../../../streamdeck_flutter.dart';




@freezed
sealed class DeviceData with _$DeviceData {
  const factory DeviceData({
    required String id,
    required String name,
    required DeviceSize size,
    required DeviceType type,
  }) = _DeviceData;

  factory DeviceData.fromJson(Map<String, dynamic> json) =>
      _$DeviceDataFromJson(json);

  const DeviceData._();
}
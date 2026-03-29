part of '../../../../streamdeck_flutter.dart';

@freezed
sealed class DeviceApplication with _$DeviceApplication {
  const factory DeviceApplication({
    required String font,
    required String language,
    required String platform,
    required String platformVersion,
    required String version,
  }) = _DeviceApplication;

  factory DeviceApplication.fromJson(Map<String, dynamic> json) => _$DeviceApplicationFromJson(json);
}

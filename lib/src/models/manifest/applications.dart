part of '../../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestApplicationsToMonitor with _$ManifestApplicationsToMonitor {
  const factory ManifestApplicationsToMonitor({
    @JsonKey(name: 'mac') List<String>? mac,
    @JsonKey(name: 'windows') List<String>? windows,
  }) = _ManifestApplicationsToMonitor;

  factory ManifestApplicationsToMonitor.fromJson(Map<String, dynamic> json) =>
      _$ManifestApplicationsToMonitorFromJson(json);
}

part of '../../../streamdeck_flutter.dart';

@freezed
sealed class PluginManifest with _$PluginManifest {
  const factory PluginManifest({
    @JsonKey(name: 'UUID') required String uuid,
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'Description') required String description,
    @JsonKey(name: 'Icon') required String icon,
    @JsonKey(name: 'Version') required String version,
    @JsonKey(name: 'SDKVersion') @Default(2) int sdkVersion,
    @JsonKey(name: 'CodePath') required String codePath,
    @JsonKey(name: 'Actions') required List<ManifestAction> actions,
    @JsonKey(name: 'OS') required List<ManifestOS> os,
    @JsonKey(name: 'Software') required ManifestSoftware software,
    @JsonKey(name: 'Author') String? author,
    @JsonKey(name: 'CodePathMac') String? codePathMac,
    @JsonKey(name: 'CodePathWin') String? codePathWin,
    @JsonKey(name: 'Category') String? category,
    @JsonKey(name: 'CategoryIcon') String? categoryIcon,
    @JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,
    @JsonKey(name: 'DefaultWindowSize') List<int>? defaultWindowSize,
    @JsonKey(name: 'URL') String? url,
    @JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? applicationsToMonitor,
    @JsonKey(name: 'Profiles') List<ManifestProfile>? profiles,
  }) = _PluginManifest;

  factory PluginManifest.fromJson(Map<String, dynamic> json) => _$PluginManifestFromJson(json);

  const PluginManifest._();
}

@JsonEnum(valueField: 'value')
enum ControllerType {
  keypad('Keypad'),
  encoder('Encoder');

  const ControllerType(this.value);

  final String value;
}

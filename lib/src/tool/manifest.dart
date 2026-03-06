import 'package:freezed_annotation/freezed_annotation.dart';

part 'manifest.freezed.dart';
part 'manifest.g.dart';

@freezed
sealed class Manifest with _$Manifest {
  @Assert(
    '(codePath != null && codePath != "") || (codePathMac != null && codePathMac != "") || (codePathWin != null && codePathWin != "")',
    'At least one code path must be specified',
  )
  @Assert('description != null && description != ""', 'Description must be a non-empty string')
  @Assert('icon != null && icon != ""', 'Icon must be a PNG file')
  @Assert('name != null && name != ""', 'Name must be a non-empty string')
  @Assert('sdkVersion > 0', 'SDK version must be greater than 0')
  @Assert('os.length > 0', 'At least one OS must be specified')
  @Assert('actions.length > 0', 'At least one action must be specified')
  const factory Manifest({
    @JsonKey(name: 'UUID') String? uuid,
    @JsonKey(name: 'Author') String? author,
    @JsonKey(name: 'CodePath') String? codePath,
    @JsonKey(name: 'Description') String? description,
    @JsonKey(name: 'Icon') String? icon,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Version') @Default('0.0.0.1') String version,
    @JsonKey(name: 'SDKVersion') @Default(1) int sdkVersion,
    @JsonKey(name: 'OS') @Default(<ManifestOs>[]) List<ManifestOs> os,
    @JsonKey(name: 'Software') @Default(ManifestSoftware(minimumVersion: '4.9')) ManifestSoftware software,
    @JsonKey(name: 'Actions') @Default([]) List<ManifestAction> actions,
    @JsonKey(name: 'Category') String? category,
    @JsonKey(name: 'CategoryIcon') String? categoryIcon,
    @JsonKey(name: 'CodePathMac') String? codePathMac,
    @JsonKey(name: 'CodePathWin') String? codePathWin,
    @JsonKey(name: 'Profiles') List<ManifestProfile>? profiles,
    @JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,
    @JsonKey(name: 'DefaultWindowSize') List<int>? defaultWindowSize,
    @JsonKey(name: 'URL') String? url,
    @JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? applicationsToMonitor,
  }) = _Manifest;

  factory Manifest.fromJson(Map<String, dynamic> json) => _$ManifestFromJson(json);
}

@freezed
sealed class ManifestOs with _$ManifestOs {
  const factory ManifestOs({
    @JsonKey(name: 'Platform') @Default(ManifestPlatform.mac) ManifestPlatform platform,
    @JsonKey(name: 'MinimumVersion') @Default('10.15') String minimumVersion,
  }) = _ManifestOs;

  factory ManifestOs.fromJson(Map<String, dynamic> json) => _$ManifestOsFromJson(json);
}

enum ManifestPlatform {
  @JsonValue('mac')
  mac,
  @JsonValue('windows')
  windows,
}

@freezed
sealed class ManifestSoftware with _$ManifestSoftware {
  const factory ManifestSoftware({@JsonKey(name: 'MinimumVersion') String? minimumVersion}) = _ManifestSoftware;

  factory ManifestSoftware.fromJson(Map<String, dynamic> json) => _$ManifestSoftwareFromJson(json);
}

@freezed
sealed class ManifestAction with _$ManifestAction {
  @Assert('uuid == null || (uuid != null && uuid != "")', 'uuid must be a non-empty string if provided')
  @Assert('name != null && name != ""', 'name must be a non-empty string')
  const factory ManifestAction({
    @JsonKey(name: 'UUID') String? uuid,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Icon') String? icon,
    @JsonKey(name: 'States') @Default([]) List<ManifestActionState> states,
    @JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,
    @JsonKey(name: 'SupportedInMultiActions') @Default(true) bool supportedInMultiActions,
    @JsonKey(name: 'Tooltip') String? tooltip,
    @JsonKey(name: 'DisableCaching') @Default(false) bool disableCaching,
    @JsonKey(name: 'DisableAutomaticStates') @Default(false) bool disableAutomaticStates,
    @JsonKey(name: 'VisibleInActionsList') @Default(true) bool visibleInActionsList,
    @JsonKey(name: 'UserTitleEnabled') @Default(true) bool userTitleEnabled,
    @JsonKey(name: 'Controllers') @Default([ManifestController.keypad]) List<ManifestController> controllers,
    @JsonKey(name: 'Encoder') ManifestEncoder? encoder,
  }) = _ManifestAction;

  factory ManifestAction.fromJson(Map<String, dynamic> json) => _$ManifestActionFromJson(json);
}

@freezed
sealed class ManifestActionState with _$ManifestActionState {
  @Assert('image != null && image != ""', 'Image must be a non-empty string')
  const factory ManifestActionState({
    @JsonKey(name: 'Image') String? image,
    @JsonKey(name: 'MultiActionImage') String? multiActionImage,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Title') String? title,
    @JsonKey(name: 'ShowTitle') String? showTitle,
    @JsonKey(name: 'TitleColor') String? titleColor,
    @JsonKey(name: 'TitleAlignment') ManifestTitleAlignment? titleAlignment,
    @JsonKey(name: 'FontFamily') String? fontFamily,
    @JsonKey(name: 'FontStyle') ManifestFontStyle? fontStyle,
    @JsonKey(name: 'FontSize') String? fontSize,
    @JsonKey(name: 'FontUnderline') @Default(false) bool fontUnderline,
  }) = _ManifestActionState;

  factory ManifestActionState.fromJson(Map<String, dynamic> json) => _$ManifestActionStateFromJson(json);
}

enum ManifestTitleAlignment { top, bottom, middle }

enum ManifestFontStyle {
  @JsonValue('Regular')
  regular,
  @JsonValue('Bold')
  bold,
  @JsonValue('Italic')
  italic,
  @JsonValue('Bold Italic')
  boldItalic,
}

enum ManifestController {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
}

@freezed
sealed class ManifestEncoder with _$ManifestEncoder {
  const factory ManifestEncoder({
    @JsonKey(name: 'background') String? background,
    @JsonKey(name: 'Icon') String? icon,
    @JsonKey(name: 'layout') String? layout,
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

  factory ManifestTriggerDescription.fromJson(Map<String, dynamic> json) =>
      _$ManifestTriggerDescriptionFromJson(json);
}

@freezed
sealed class ManifestProfile with _$ManifestProfile {
  @Assert('name != null && name != ""', 'Name must be a non-empty string if provided')
  @Assert(
    'deviceType == null || (deviceType != null && deviceType > 0)',
    'Device type must be a positive integer if provided',
  )
  const factory ManifestProfile({
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'DeviceType') int? deviceType,
    @JsonKey(name: 'Readonly') @Default(false) bool readonly,
    @JsonKey(name: 'DontAutoSwitchWhenInstalled') @Default(false) bool dontAutoSwitchWhenInstalled,
  }) = _ManifestProfile;

  factory ManifestProfile.fromJson(Map<String, dynamic> json) => _$ManifestProfileFromJson(json);
}

@freezed
sealed class ManifestApplicationsToMonitor with _$ManifestApplicationsToMonitor {
  const factory ManifestApplicationsToMonitor({
    @JsonKey(name: 'mac') @Default([]) List<String> mac,
    @JsonKey(name: 'windows') @Default([]) List<String> windows,
  }) = _ManifestApplicationsToMonitor;

  factory ManifestApplicationsToMonitor.fromJson(Map<String, dynamic> json) =>
      _$ManifestApplicationsToMonitorFromJson(json);
}

part of '../streamdeck_flutter.dart';

// -- Plugin Manifest (top-level) --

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

// -- Controller Type --

@JsonEnum(valueField: 'value')
enum ControllerType {
  keypad('Keypad'),
  encoder('Encoder');

  const ControllerType(this.value);

  final String value;
}

// -- Action --

@freezed
sealed class ManifestAction with _$ManifestAction {
  const factory ManifestAction({
    @JsonKey(name: 'UUID') required String id,
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'States') required List<ManifestState> states,
    @JsonKey(name: 'Icon') String? icon,
    @JsonKey(name: 'Tooltip') String? tooltip,
    @JsonKey(name: 'Controllers')
    @Default([ControllerType.keypad, ControllerType.encoder])
    List<ControllerType> controllers,
    @JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,
    @JsonKey(name: 'SupportedInMultiActions') @Default(true) bool supportedInMultiActions,
    @JsonKey(name: 'DisableCaching') @Default(false) bool disableCaching,
    @JsonKey(name: 'DisableAutomaticStates') @Default(false) bool disableAutomaticStates,
    @JsonKey(name: 'VisibleInActionsList') @Default(true) bool visibleInActionsList,
    @JsonKey(name: 'UserTitleEnabled') @Default(true) bool userTitleEnabled,
    @JsonKey(name: 'Encoder') ManifestEncoder? encoder,
    @JsonKey(includeFromJson: false, includeToJson: false) ActionWidgetBuilder? builder,
  }) = _ManifestAction;

  /// Keypad-only action (no encoder/dial support).
  factory ManifestAction.keypad({
    required String id,
    required String name,
    required List<ManifestState> states,
    String? icon,
    String? tooltip,
    String? propertyInspectorPath,
    ActionWidgetBuilder? builder,
  }) {
    return ManifestAction(
      id: id,
      name: name,
      states: states,
      icon: icon,
      tooltip: tooltip,
      controllers: const [ControllerType.keypad],
      propertyInspectorPath: propertyInspectorPath,
      builder: builder,
    );
  }

  /// Encoder-only action (no keypad support).
  factory ManifestAction.encoder({
    required String id,
    required String name,
    required List<ManifestState> states,
    String? icon,
    String? tooltip,
    ManifestEncoder? encoder,
    String? propertyInspectorPath,
    ActionWidgetBuilder? builder,
  }) {
    return ManifestAction(
      id: id,
      name: name,
      states: states,
      icon: icon,
      tooltip: tooltip,
      controllers: const [ControllerType.encoder],
      encoder: encoder,
      propertyInspectorPath: propertyInspectorPath,
      builder: builder,
    );
  }

  factory ManifestAction.fromJson(Map<String, dynamic> json) =>
      _$ManifestActionFromJson(json);

  const ManifestAction._();

  bool get hasKeypad => controllers.contains(ControllerType.keypad);

  bool get hasEncoder => controllers.contains(ControllerType.encoder);
}

// -- State --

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
    @JsonKey(includeFromJson: false, includeToJson: false)
    ActionWidgetBuilder? builder,
  }) = _ManifestState;

  factory ManifestState.fromJson(Map<String, dynamic> json) => _$ManifestStateFromJson(json);
}

// -- Encoder --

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

// -- Trigger Description --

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

// -- OS --

@freezed
sealed class ManifestOS with _$ManifestOS {
  const factory ManifestOS({
    @JsonKey(name: 'Platform') required String platform,
    @JsonKey(name: 'MinimumVersion') required String minimumVersion,
  }) = _ManifestOS;

  factory ManifestOS.fromJson(Map<String, dynamic> json) => _$ManifestOSFromJson(json);
}

// -- Software --

@freezed
sealed class ManifestSoftware with _$ManifestSoftware {
  const factory ManifestSoftware({@JsonKey(name: 'MinimumVersion') String? minimumVersion}) = _ManifestSoftware;

  factory ManifestSoftware.fromJson(Map<String, dynamic> json) => _$ManifestSoftwareFromJson(json);
}

// -- Applications To Monitor --

@freezed
sealed class ManifestApplicationsToMonitor with _$ManifestApplicationsToMonitor {
  const factory ManifestApplicationsToMonitor({
    @JsonKey(name: 'mac') List<String>? mac,
    @JsonKey(name: 'windows') List<String>? windows,
  }) = _ManifestApplicationsToMonitor;

  factory ManifestApplicationsToMonitor.fromJson(Map<String, dynamic> json) =>
      _$ManifestApplicationsToMonitorFromJson(json);
}

// -- Profile --

@freezed
sealed class ManifestProfile with _$ManifestProfile {
  const factory ManifestProfile({
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'DeviceType') required int deviceType,
    @JsonKey(name: 'Readonly') @Default(false) bool readonly,
    @JsonKey(name: 'DontAutoSwitchWhenInstalled') @Default(false) bool dontAutoSwitchWhenInstalled,
  }) = _ManifestProfile;

  factory ManifestProfile.fromJson(Map<String, dynamic> json) => _$ManifestProfileFromJson(json);
}

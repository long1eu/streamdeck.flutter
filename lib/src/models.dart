part of '../streamdeck_flutter.dart';

enum ActionType {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
}

@freezed
sealed class DeviceConnection with _$DeviceConnection {
  const factory DeviceConnection({
    required int port,
    required String uuid,
    required String registerEvent,
    required Map<String, dynamic> info,
  }) = _DeviceConnection;

  factory DeviceConnection.fromArgs(List<String> args) {
    int? port;
    String? uuid;
    String? registerEvent;
    Map<String, dynamic>? info;

    for (var i = 0; i < args.length; i++) {
      switch (args[i]) {
        case '-port':
          if (++i >= args.length) throw ArgumentError('Missing value for -port');
          port = int.parse(args[i]);
        case '-pluginUUID':
          if (++i >= args.length) throw ArgumentError('Missing value for -pluginUUID');
          uuid = args[i];
        case '-registerEvent':
          if (++i >= args.length) throw ArgumentError('Missing value for -registerEvent');
          registerEvent = args[i];
        case '-info':
          if (++i >= args.length) throw ArgumentError('Missing value for -info');
          info = jsonDecode(args[i]) as Map<String, dynamic>;
      }
    }

    if (port == null || uuid == null || registerEvent == null || info == null) {
      throw ArgumentError('Missing required arguments');
    }

    return DeviceConnection(port: port, uuid: uuid, registerEvent: registerEvent, info: info);
  }

  factory DeviceConnection.fromJson(Map<String, dynamic> json) => _$DeviceConnectionFromJson(json);
}

@freezed
sealed class ActionFrame with _$ActionFrame {
  const factory ActionFrame({
    required ActionInfo action,
    required GlobalKey boundary,
    @Default(-1) int hash,
    @Default(true) bool dirty,
    @Default(false) bool animating,
    @Default([]) List<int> bytes,
  }) = _ActionFrame;
}

@freezed
sealed class FrameTiming with _$FrameTiming {
  const factory FrameTiming({required int capture, required int hash, required int png}) = _FrameTiming;

  const FrameTiming._();

  FrameTiming operator +(FrameTiming other) {
    return FrameTiming(capture: capture + other.capture, hash: hash + other.hash, png: png + other.png);
  }
}

@freezed
sealed class ActionInfo with _$ActionInfo {
  const factory ActionInfo({
    required String action,
    required String context,
    required String device,
    @_contextPayloadConverter required ContextPayload payload,
    required ActionType type,
    @Default({}) Map<String, Object?> settings,
    @Default(0) int state,
  }) = _ActionInfo;

  factory ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

  const ActionInfo._();

  /// Typed settings accessor with optional default.
  ///
  /// ```dart
  /// final color = action.setting<String>('color') ?? '#FFFFFF';
  /// final speed = action.setting<double>('speed', 1.0);
  /// ```
  T? setting<T>(String key, [T? defaultValue]) {
    final value = payload.settings[key];
    if (value is T) return value;
    return defaultValue;
  }
}

const ContextPayloadConverter _contextPayloadConverter = ContextPayloadConverter();

class ContextPayloadConverter implements JsonConverter<ContextPayload, Map<String, dynamic>> {
  const ContextPayloadConverter();

  @override
  sd.ContextPayload fromJson(Map<String, dynamic> json) {
    return sd.ContextPayload.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(sd.ContextPayload object) {
    return object.toJson();
  }
}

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

  factory ManifestAction.fromJson(Map<String, dynamic> json) => _$ManifestActionFromJson(json);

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
    @JsonKey(includeFromJson: false, includeToJson: false) ActionWidgetBuilder? builder,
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

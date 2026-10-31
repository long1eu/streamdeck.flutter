import 'package:freezed_annotation/freezed_annotation.dart';

part 'protocol.freezed.dart';
part 'protocol.g.dart';

// ---------------------------------------------------------------------------
// Base event types
// ---------------------------------------------------------------------------

/// Base class for all Stream Deck WebSocket events.
///
/// Sealed so that a `switch` over events is checked for exhaustiveness.
sealed class StreamDeckEvent {
  String get event;

  Map<String, Object?> toJson();
}

/// An event for one action, identified by its [context].
sealed class ActionEvent implements StreamDeckEvent {
  String get action;

  String get context;
}

/// The kind of control an action sits on.
enum Controller {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
}

// ---------------------------------------------------------------------------
// Received events — action context events
// ---------------------------------------------------------------------------

@freezed
sealed class WillAppearEvent with _$WillAppearEvent implements ActionEvent {
  const factory WillAppearEvent({
    required String action,
    required String context,
    required String device,
    required ActionPayload payload,
  }) = _WillAppearEvent;

  const WillAppearEvent._();

  factory WillAppearEvent.fromJson(Map<String, dynamic> json) => _$WillAppearEventFromJson(json);

  @override
  String get event => 'willAppear';
}

@freezed
sealed class WillDisappearEvent with _$WillDisappearEvent implements ActionEvent {
  const factory WillDisappearEvent({
    required String action,
    required String context,
    required String device,
    required ActionPayload payload,
  }) = _WillDisappearEvent;

  const WillDisappearEvent._();

  factory WillDisappearEvent.fromJson(Map<String, dynamic> json) => _$WillDisappearEventFromJson(json);

  @override
  String get event => 'willDisappear';
}

@freezed
sealed class DidReceiveSettingsEvent with _$DidReceiveSettingsEvent implements ActionEvent {
  const factory DidReceiveSettingsEvent({
    required String action,
    required String context,
    required String device,
    required ActionPayload payload,
  }) = _DidReceiveSettingsEvent;

  const DidReceiveSettingsEvent._();

  factory DidReceiveSettingsEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveSettingsEventFromJson(json);

  @override
  String get event => 'didReceiveSettings';
}

@freezed
sealed class KeyDownEvent with _$KeyDownEvent implements ActionEvent {
  const factory KeyDownEvent({
    required String action,
    required String context,
    required String device,
    required KeyPayload payload,
  }) = _KeyDownEvent;

  const KeyDownEvent._();

  factory KeyDownEvent.fromJson(Map<String, dynamic> json) => _$KeyDownEventFromJson(json);

  @override
  String get event => 'keyDown';
}

@freezed
sealed class KeyUpEvent with _$KeyUpEvent implements ActionEvent {
  const factory KeyUpEvent({
    required String action,
    required String context,
    required String device,
    required KeyPayload payload,
  }) = _KeyUpEvent;

  const KeyUpEvent._();

  factory KeyUpEvent.fromJson(Map<String, dynamic> json) => _$KeyUpEventFromJson(json);

  @override
  String get event => 'keyUp';
}

@freezed
sealed class DialRotateEvent with _$DialRotateEvent implements ActionEvent {
  const factory DialRotateEvent({
    required String action,
    required String context,
    required String device,
    required DialRotatePayload payload,
  }) = _DialRotateEvent;

  const DialRotateEvent._();

  factory DialRotateEvent.fromJson(Map<String, dynamic> json) => _$DialRotateEventFromJson(json);

  @override
  String get event => 'dialRotate';
}

@freezed
sealed class DialDownEvent with _$DialDownEvent implements ActionEvent {
  const factory DialDownEvent({
    required String action,
    required String context,
    required String device,
    required DialPressPayload payload,
  }) = _DialDownEvent;

  const DialDownEvent._();

  factory DialDownEvent.fromJson(Map<String, dynamic> json) => _$DialDownEventFromJson(json);

  @override
  String get event => 'dialDown';
}

@freezed
sealed class DialUpEvent with _$DialUpEvent implements ActionEvent {
  const factory DialUpEvent({
    required String action,
    required String context,
    required String device,
    required DialPressPayload payload,
  }) = _DialUpEvent;

  const DialUpEvent._();

  factory DialUpEvent.fromJson(Map<String, dynamic> json) => _$DialUpEventFromJson(json);

  @override
  String get event => 'dialUp';
}

@freezed
sealed class TouchTapEvent with _$TouchTapEvent implements ActionEvent {
  const factory TouchTapEvent({
    required String action,
    required String context,
    required String device,
    required TouchTapPayload payload,
  }) = _TouchTapEvent;

  const TouchTapEvent._();

  factory TouchTapEvent.fromJson(Map<String, dynamic> json) => _$TouchTapEventFromJson(json);

  @override
  String get event => 'touchTap';
}

@freezed
sealed class TitleParametersDidChangeEvent with _$TitleParametersDidChangeEvent implements ActionEvent {
  const factory TitleParametersDidChangeEvent({
    required String action,
    required String context,
    required String device,
    required TitleParametersDidChangePayload payload,
  }) = _TitleParametersDidChangeEvent;

  const TitleParametersDidChangeEvent._();

  factory TitleParametersDidChangeEvent.fromJson(Map<String, dynamic> json) =>
      _$TitleParametersDidChangeEventFromJson(json);

  @override
  String get event => 'titleParametersDidChange';
}

@freezed
sealed class PropertyInspectorDidAppearEvent with _$PropertyInspectorDidAppearEvent implements ActionEvent {
  const factory PropertyInspectorDidAppearEvent({
    required String action,
    required String context,
    required String device,
  }) = _PropertyInspectorDidAppearEvent;

  const PropertyInspectorDidAppearEvent._();

  factory PropertyInspectorDidAppearEvent.fromJson(Map<String, dynamic> json) =>
      _$PropertyInspectorDidAppearEventFromJson(json);

  @override
  String get event => 'propertyInspectorDidAppear';
}

@freezed
sealed class PropertyInspectorDidDisappearEvent with _$PropertyInspectorDidDisappearEvent implements ActionEvent {
  const factory PropertyInspectorDidDisappearEvent({
    required String action,
    required String context,
    required String device,
  }) = _PropertyInspectorDidDisappearEvent;

  const PropertyInspectorDidDisappearEvent._();

  factory PropertyInspectorDidDisappearEvent.fromJson(Map<String, dynamic> json) =>
      _$PropertyInspectorDidDisappearEventFromJson(json);

  @override
  String get event => 'propertyInspectorDidDisappear';
}

/// Stream Deck 7.1+: resource images resolved for an action.
@freezed
sealed class DidReceiveResourcesEvent with _$DidReceiveResourcesEvent implements ActionEvent {
  const factory DidReceiveResourcesEvent({
    required String action,
    required String context,
    required String device,
    required ActionPayload payload,
  }) = _DidReceiveResourcesEvent;

  const DidReceiveResourcesEvent._();

  factory DidReceiveResourcesEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveResourcesEventFromJson(json);

  @override
  String get event => 'didReceiveResources';
}

// ---------------------------------------------------------------------------
// Received events — non-action events
// ---------------------------------------------------------------------------

@freezed
sealed class ApplicationDidLaunchEvent with _$ApplicationDidLaunchEvent implements StreamDeckEvent {
  const factory ApplicationDidLaunchEvent({required ApplicationPayload payload}) = _ApplicationDidLaunchEvent;

  const ApplicationDidLaunchEvent._();

  factory ApplicationDidLaunchEvent.fromJson(Map<String, dynamic> json) => _$ApplicationDidLaunchEventFromJson(json);

  @override
  String get event => 'applicationDidLaunch';
}

@freezed
sealed class ApplicationDidTerminateEvent with _$ApplicationDidTerminateEvent implements StreamDeckEvent {
  const factory ApplicationDidTerminateEvent({required ApplicationPayload payload}) = _ApplicationDidTerminateEvent;

  const ApplicationDidTerminateEvent._();

  factory ApplicationDidTerminateEvent.fromJson(Map<String, dynamic> json) =>
      _$ApplicationDidTerminateEventFromJson(json);

  @override
  String get event => 'applicationDidTerminate';
}

@freezed
sealed class DeviceDidConnectEvent with _$DeviceDidConnectEvent implements StreamDeckEvent {
  const factory DeviceDidConnectEvent({required String device, required Map<String, dynamic> deviceInfo}) =
      _DeviceDidConnectEvent;

  const DeviceDidConnectEvent._();

  factory DeviceDidConnectEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidConnectEventFromJson(json);

  @override
  String get event => 'deviceDidConnect';
}

@freezed
sealed class DeviceDidDisconnectEvent with _$DeviceDidDisconnectEvent implements StreamDeckEvent {
  const factory DeviceDidDisconnectEvent({required String device}) = _DeviceDidDisconnectEvent;

  const DeviceDidDisconnectEvent._();

  factory DeviceDidDisconnectEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidDisconnectEventFromJson(json);

  @override
  String get event => 'deviceDidDisconnect';
}

/// Stream Deck 7.0+: a device's properties changed.
@freezed
sealed class DeviceDidChangeEvent with _$DeviceDidChangeEvent implements StreamDeckEvent {
  const factory DeviceDidChangeEvent({required String device, required Map<String, dynamic> deviceInfo}) =
      _DeviceDidChangeEvent;

  const DeviceDidChangeEvent._();

  factory DeviceDidChangeEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidChangeEventFromJson(json);

  @override
  String get event => 'deviceDidChange';
}

@freezed
sealed class DidReceiveGlobalSettingsEvent with _$DidReceiveGlobalSettingsEvent implements StreamDeckEvent {
  const factory DidReceiveGlobalSettingsEvent({required Map<String, Object?> payload}) = _DidReceiveGlobalSettingsEvent;

  const DidReceiveGlobalSettingsEvent._();

  factory DidReceiveGlobalSettingsEvent.fromJson(Map<String, dynamic> json) =>
      _$DidReceiveGlobalSettingsEventFromJson(json);

  @override
  String get event => 'didReceiveGlobalSettings';

  Map<String, Object?> get settings => (payload['settings'] as Map<String, Object?>?) ?? const {};
}

@freezed
sealed class SendToPluginEvent with _$SendToPluginEvent implements ActionEvent {
  const factory SendToPluginEvent({
    required String action,
    required String context,
    @Default({}) Map<String, Object?> payload,
  }) = _SendToPluginEvent;

  const SendToPluginEvent._();

  factory SendToPluginEvent.fromJson(Map<String, dynamic> json) => _$SendToPluginEventFromJson(json);

  @override
  String get event => 'sendToPlugin';
}

@freezed
sealed class SystemDidWakeUpEvent with _$SystemDidWakeUpEvent implements StreamDeckEvent {
  const factory SystemDidWakeUpEvent() = _SystemDidWakeUpEvent;

  const SystemDidWakeUpEvent._();

  factory SystemDidWakeUpEvent.fromJson(Map<String, dynamic> json) => _$SystemDidWakeUpEventFromJson(json);

  @override
  String get event => 'systemDidWakeUp';
}

/// A deep-link URL was received for this plugin.
@freezed
sealed class DidReceiveDeepLinkEvent with _$DidReceiveDeepLinkEvent implements StreamDeckEvent {
  const factory DidReceiveDeepLinkEvent({required Map<String, Object?> payload}) = _DidReceiveDeepLinkEvent;

  const DidReceiveDeepLinkEvent._();

  factory DidReceiveDeepLinkEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveDeepLinkEventFromJson(json);

  @override
  String get event => 'didReceiveDeepLink';

  String get url => payload['url'] as String;
}

/// Secrets (e.g. API keys) delivered to the plugin.
@freezed
sealed class DidReceiveSecretsEvent with _$DidReceiveSecretsEvent implements StreamDeckEvent {
  const factory DidReceiveSecretsEvent({required Map<String, Object?> payload}) = _DidReceiveSecretsEvent;

  const DidReceiveSecretsEvent._();

  factory DidReceiveSecretsEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveSecretsEventFromJson(json);

  @override
  String get event => 'didReceiveSecrets';

  Map<String, Object?> get secrets => (payload['secrets'] as Map<String, Object?>?) ?? const {};
}

// ---------------------------------------------------------------------------
// Action state and event payloads
// ---------------------------------------------------------------------------

/// The current state of a visible action, as tracked by the client.
@freezed
sealed class ActionInfo with _$ActionInfo {
  factory ActionInfo({
    required String action,
    required String context,
    required String device,
    required ActionPayload payload,
  }) = _ActionInfo;

  ActionInfo._();

  factory ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

  factory ActionInfo.fromEvent(WillAppearEvent event) {
    return ActionInfo(action: event.action, context: event.context, device: event.device, payload: event.payload);
  }

  /// The action's ID without the plugin UUID prefix.
  @override
  late final String id = action.split('.').last;
}

@freezed
sealed class Coordinates with _$Coordinates {
  const factory Coordinates({required int column, required int row}) = _Coordinates;

  factory Coordinates.fromJson(Map<String, dynamic> json) => _$CoordinatesFromJson(json);
}

@freezed
sealed class ActionPayload with _$ActionPayload {
  const factory ActionPayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    @Default(0) int state,
    @Default(false) bool isInMultiAction,
    Controller? controller,
    @Default({}) Map<String, String> resources,
  }) = _ActionPayload;

  factory ActionPayload.fromJson(Map<String, dynamic> json) => _$ActionPayloadFromJson(json);

  const ActionPayload._();

  /// Typed settings accessor with optional default.
  T? setting<T>(String key, [T? defaultValue]) {
    final value = settings[key];
    if (value is T) return value;
    return defaultValue;
  }
}

@freezed
sealed class KeyPayload with _$KeyPayload {
  const factory KeyPayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    int? state,
    @Default(false) bool isInMultiAction,
    String? controller,
    int? userDesiredState,
  }) = _KeyPayload;

  factory KeyPayload.fromJson(Map<String, dynamic> json) => _$KeyPayloadFromJson(json);
}

@freezed
sealed class DialPressPayload with _$DialPressPayload {
  const factory DialPressPayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    @Default(false) bool pressed,
    String? controller,
  }) = _DialPressPayload;

  factory DialPressPayload.fromJson(Map<String, dynamic> json) => _$DialPressPayloadFromJson(json);
}

@freezed
sealed class DialRotatePayload with _$DialRotatePayload {
  const factory DialRotatePayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    required int ticks,
    @Default(false) bool pressed,
    String? controller,
  }) = _DialRotatePayload;

  factory DialRotatePayload.fromJson(Map<String, dynamic> json) => _$DialRotatePayloadFromJson(json);
}

@freezed
sealed class TouchTapPayload with _$TouchTapPayload {
  const factory TouchTapPayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    required List<int> tapPos,
    @Default(false) bool hold,
    String? controller,
  }) = _TouchTapPayload;

  factory TouchTapPayload.fromJson(Map<String, dynamic> json) => _$TouchTapPayloadFromJson(json);
}

@freezed
sealed class ApplicationPayload with _$ApplicationPayload {
  const factory ApplicationPayload({required String application}) = _ApplicationPayload;

  factory ApplicationPayload.fromJson(Map<String, dynamic> json) => _$ApplicationPayloadFromJson(json);
}

@freezed
sealed class TitleParametersDidChangePayload with _$TitleParametersDidChangePayload {
  const factory TitleParametersDidChangePayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    int? state,
    String? controller,
    @Default('') String title,
    required TitleParameters titleParameters,
  }) = _TitleParametersDidChangePayload;

  factory TitleParametersDidChangePayload.fromJson(Map<String, dynamic> json) =>
      _$TitleParametersDidChangePayloadFromJson(json);
}

@freezed
sealed class TitleParameters with _$TitleParameters {
  const factory TitleParameters({
    @Default('') String fontFamily,
    @Default(12) int fontSize,
    @Default('') String fontStyle,
    @Default(false) bool fontUnderline,
    @Default(true) bool showTitle,
    @Default('middle') String titleAlignment,
    @Default('#ffffff') String titleColor,
  }) = _TitleParameters;

  factory TitleParameters.fromJson(Map<String, dynamic> json) => _$TitleParametersFromJson(json);
}

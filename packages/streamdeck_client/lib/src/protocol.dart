import 'package:freezed_annotation/freezed_annotation.dart';

part 'protocol.freezed.dart';
part 'protocol.g.dart';

// ---------------------------------------------------------------------------
// Base event types (plain abstract classes for the inheritance hierarchy)
// ---------------------------------------------------------------------------

/// Base class for all Stream Deck WebSocket events.
abstract class SdEvent {
  String get event;

  Map<String, Object?> toJson();
}

/// Received event with action context (action, context, device).
abstract class CommonReceivedEvent implements SdEvent {
  String get action;

  String get context;

  String get device;
}

enum ActionType {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
}

// ---------------------------------------------------------------------------
// Received events — action context events
// ---------------------------------------------------------------------------

// typedef WillAppearEvent = ActionInfo;

@freezed
sealed class ActionInfo with _$ActionInfo implements CommonReceivedEvent {
  const factory ActionInfo({
    required String action,
    required String context,
    required String device,
    required ContextPayload payload,
  }) = _ActionInfo;

  const ActionInfo._();

  factory ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

  @override
  String get event => 'willAppear';
}

@freezed
sealed class WillDisappearEvent with _$WillDisappearEvent implements CommonReceivedEvent {
  const factory WillDisappearEvent({
    required String action,
    required String context,
    required String device,
    required ContextPayload payload,
  }) = _WillDisappearEvent;

  const WillDisappearEvent._();

  factory WillDisappearEvent.fromJson(Map<String, dynamic> json) => _$WillDisappearEventFromJson(json);

  @override
  String get event => 'willDisappear';
}

@freezed
sealed class DidReceiveSettingsEvent with _$DidReceiveSettingsEvent implements CommonReceivedEvent {
  const factory DidReceiveSettingsEvent({
    required String action,
    required String context,
    required String device,
    required ContextPayload payload,
  }) = _DidReceiveSettingsEvent;

  const DidReceiveSettingsEvent._();

  factory DidReceiveSettingsEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveSettingsEventFromJson(json);

  @override
  String get event => 'didReceiveSettings';
}

@freezed
sealed class KeyDownEvent with _$KeyDownEvent implements CommonReceivedEvent {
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
sealed class KeyUpEvent with _$KeyUpEvent implements CommonReceivedEvent {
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
sealed class DialRotateEvent with _$DialRotateEvent implements CommonReceivedEvent {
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
sealed class DialPressEvent with _$DialPressEvent implements CommonReceivedEvent {
  const factory DialPressEvent({
    required String action,
    required String context,
    required String device,
    required DialPressPayload payload,
  }) = _DialPressEvent;

  const DialPressEvent._();

  factory DialPressEvent.fromJson(Map<String, dynamic> json) => _$DialPressEventFromJson(json);

  @override
  String get event => 'dialPress';
}

@freezed
sealed class DialDownEvent with _$DialDownEvent implements CommonReceivedEvent {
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
sealed class DialUpEvent with _$DialUpEvent implements CommonReceivedEvent {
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
sealed class TouchTapEvent with _$TouchTapEvent implements CommonReceivedEvent {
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
sealed class TitleParametersDidChangeEvent with _$TitleParametersDidChangeEvent implements CommonReceivedEvent {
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
sealed class PropertyInspectorDidAppearEvent with _$PropertyInspectorDidAppearEvent implements CommonReceivedEvent {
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
sealed class PropertyInspectorDidDisappearEvent
    with _$PropertyInspectorDidDisappearEvent
    implements CommonReceivedEvent {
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
sealed class DidReceiveResourcesEvent with _$DidReceiveResourcesEvent implements CommonReceivedEvent {
  const factory DidReceiveResourcesEvent({
    required String action,
    required String context,
    required String device,
    required ContextPayload payload,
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
sealed class ApplicationDidLaunchEvent with _$ApplicationDidLaunchEvent implements SdEvent {
  const factory ApplicationDidLaunchEvent({required ApplicationPayload payload}) = _ApplicationDidLaunchEvent;

  const ApplicationDidLaunchEvent._();

  factory ApplicationDidLaunchEvent.fromJson(Map<String, dynamic> json) => _$ApplicationDidLaunchEventFromJson(json);

  @override
  String get event => 'applicationDidLaunch';
}

@freezed
sealed class ApplicationDidTerminateEvent with _$ApplicationDidTerminateEvent implements SdEvent {
  const factory ApplicationDidTerminateEvent({required ApplicationPayload payload}) = _ApplicationDidTerminateEvent;

  const ApplicationDidTerminateEvent._();

  factory ApplicationDidTerminateEvent.fromJson(Map<String, dynamic> json) =>
      _$ApplicationDidTerminateEventFromJson(json);

  @override
  String get event => 'applicationDidTerminate';
}

@freezed
sealed class DeviceDidConnectEvent with _$DeviceDidConnectEvent implements SdEvent {
  const factory DeviceDidConnectEvent({required String device, required Map<String, dynamic> deviceInfo}) =
      _DeviceDidConnectEvent;

  const DeviceDidConnectEvent._();

  factory DeviceDidConnectEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidConnectEventFromJson(json);

  @override
  String get event => 'deviceDidConnect';
}

@freezed
sealed class DeviceDidDisconnectEvent with _$DeviceDidDisconnectEvent implements SdEvent {
  const factory DeviceDidDisconnectEvent({required String device}) = _DeviceDidDisconnectEvent;

  const DeviceDidDisconnectEvent._();

  factory DeviceDidDisconnectEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidDisconnectEventFromJson(json);

  @override
  String get event => 'deviceDidDisconnect';
}

/// Stream Deck 7.0+: a device's properties changed.
@freezed
sealed class DeviceDidChangeEvent with _$DeviceDidChangeEvent implements SdEvent {
  const factory DeviceDidChangeEvent({required String device, required Map<String, dynamic> deviceInfo}) =
      _DeviceDidChangeEvent;

  const DeviceDidChangeEvent._();

  factory DeviceDidChangeEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidChangeEventFromJson(json);

  @override
  String get event => 'deviceDidChange';
}

@freezed
sealed class DidReceiveGlobalSettingsEvent with _$DidReceiveGlobalSettingsEvent implements SdEvent {
  const factory DidReceiveGlobalSettingsEvent({required Map<String, Object?> payload}) = _DidReceiveGlobalSettingsEvent;

  const DidReceiveGlobalSettingsEvent._();

  factory DidReceiveGlobalSettingsEvent.fromJson(Map<String, dynamic> json) =>
      _$DidReceiveGlobalSettingsEventFromJson(json);

  @override
  String get event => 'didReceiveGlobalSettings';

  Map<String, Object?> get settings => (payload['settings'] as Map<String, Object?>?) ?? const {};
}

@freezed
sealed class SendToPluginEvent with _$SendToPluginEvent implements SdEvent {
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
sealed class SystemDidWakeUpEvent with _$SystemDidWakeUpEvent implements SdEvent {
  const factory SystemDidWakeUpEvent() = _SystemDidWakeUpEvent;

  const SystemDidWakeUpEvent._();

  factory SystemDidWakeUpEvent.fromJson(Map<String, dynamic> json) => _$SystemDidWakeUpEventFromJson(json);

  @override
  String get event => 'systemDidWakeUp';
}

/// A deep-link URL was received for this plugin.
@freezed
sealed class DidReceiveDeepLinkEvent with _$DidReceiveDeepLinkEvent implements SdEvent {
  const factory DidReceiveDeepLinkEvent({required Map<String, Object?> payload}) = _DidReceiveDeepLinkEvent;

  const DidReceiveDeepLinkEvent._();

  factory DidReceiveDeepLinkEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveDeepLinkEventFromJson(json);

  @override
  String get event => 'didReceiveDeepLink';

  String get url => payload['url'] as String;
}

/// Secrets (e.g. API keys) delivered to the plugin.
@freezed
sealed class DidReceiveSecretsEvent with _$DidReceiveSecretsEvent implements SdEvent {
  const factory DidReceiveSecretsEvent({required Map<String, Object?> payload}) = _DidReceiveSecretsEvent;

  const DidReceiveSecretsEvent._();

  factory DidReceiveSecretsEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveSecretsEventFromJson(json);

  @override
  String get event => 'didReceiveSecrets';

  Map<String, Object?> get secrets => (payload['secrets'] as Map<String, Object?>?) ?? const {};
}

@freezed
sealed class Coordinates with _$Coordinates {
  const factory Coordinates({required int column, required int row}) = _Coordinates;

  factory Coordinates.fromJson(Map<String, dynamic> json) => _$CoordinatesFromJson(json);
}

@freezed
sealed class ContextPayload with _$ContextPayload {
  const factory ContextPayload({
    @Default({}) Map<String, Object?> settings,
    required Coordinates coordinates,
    @Default(0) int state,
    @Default(false) bool isInMultiAction,
    ActionType? controller,
    @Default({}) Map<String, String> resources,
  }) = _ContextPayload;

  factory ContextPayload.fromJson(Map<String, dynamic> json) => _$ContextPayloadFromJson(json);

  const ContextPayload._();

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

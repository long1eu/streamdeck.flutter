part of '../../../streamdeck_flutter.dart';

enum ActionType {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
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

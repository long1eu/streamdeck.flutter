// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'streamdeck_flutter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PluginSetup _$PluginSetupFromJson(Map<String, dynamic> json) => _PluginSetup(
  port: (json['port'] as num).toInt(),
  uuid: json['uuid'] as String,
  registerEvent: json['registerEvent'] as String,
  info: json['info'] as Map<String, dynamic>,
);

Map<String, dynamic> _$PluginSetupToJson(_PluginSetup instance) =>
    <String, dynamic>{
      'port': instance.port,
      'uuid': instance.uuid,
      'registerEvent': instance.registerEvent,
      'info': instance.info,
    };

_ActionInfo _$ActionInfoFromJson(Map<String, dynamic> json) => _ActionInfo(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: _contextPayloadConverter.fromJson(
    json['payload'] as Map<String, dynamic>,
  ),
  type: $enumDecode(_$ActionTypeEnumMap, json['type']),
  settings: json['settings'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$ActionInfoToJson(_ActionInfo instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': _contextPayloadConverter.toJson(instance.payload),
      'type': _$ActionTypeEnumMap[instance.type]!,
      'settings': instance.settings,
    };

const _$ActionTypeEnumMap = {
  ActionType.keypad: 'Keypad',
  ActionType.encoder: 'Encoder',
};

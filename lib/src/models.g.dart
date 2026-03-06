// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActionContextWillAppear _$ActionContextWillAppearFromJson(
  Map<String, dynamic> json,
) => ActionContextWillAppear(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  event: json['event'] as String,
  payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActionContextWillAppearToJson(
  ActionContextWillAppear instance,
) => <String, dynamic>{
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
  'event': instance.event,
  'payload': instance.payload,
};

ActionContextDidReceiveSettings _$ActionContextDidReceiveSettingsFromJson(
  Map<String, dynamic> json,
) => ActionContextDidReceiveSettings(
  id: json['id'] as String?,
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  event: json['event'] as String,
  payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActionContextDidReceiveSettingsToJson(
  ActionContextDidReceiveSettings instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
  'event': instance.event,
  'payload': instance.payload,
};

_ActionPayload _$ActionPayloadFromJson(
  Map<String, dynamic> json,
) => _ActionPayload(
  type:
      $enumDecodeNullable(_$ActionTypeEnumMap, json['controller']) ??
      ActionType.keypad,
  coordinates: json['coordinates'] == null
      ? const ActionCoordinates()
      : ActionCoordinates.fromJson(json['coordinates'] as Map<String, dynamic>),
  isInMultiAction: json['isInMultiAction'] as bool? ?? false,
  resources:
      (json['resources'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  settings:
      json['settings'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  state: (json['state'] as num?)?.toInt(),
);

Map<String, dynamic> _$ActionPayloadToJson(_ActionPayload instance) =>
    <String, dynamic>{
      'controller': _$ActionTypeEnumMap[instance.type]!,
      'coordinates': instance.coordinates,
      'isInMultiAction': instance.isInMultiAction,
      'resources': instance.resources,
      'settings': instance.settings,
      'state': ?instance.state,
    };

const _$ActionTypeEnumMap = {
  ActionType.keypad: 'Keypad',
  ActionType.encoder: 'Encoder',
};

_ActionCoordinates _$ActionCoordinatesFromJson(Map<String, dynamic> json) =>
    _ActionCoordinates(
      column: (json['column'] as num?)?.toInt() ?? 0,
      row: (json['row'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ActionCoordinatesToJson(_ActionCoordinates instance) =>
    <String, dynamic>{'column': instance.column, 'row': instance.row};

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

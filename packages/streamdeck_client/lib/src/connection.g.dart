// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConnectionInfo _$ConnectionInfoFromJson(Map<String, dynamic> json) =>
    _ConnectionInfo(
      port: (json['port'] as num).toInt(),
      uuid: json['uuid'] as String,
      registerEvent: json['registerEvent'] as String,
      info: DeviceInfo.fromJson(json['info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConnectionInfoToJson(_ConnectionInfo instance) =>
    <String, dynamic>{
      'port': instance.port,
      'uuid': instance.uuid,
      'registerEvent': instance.registerEvent,
      'info': instance.info,
    };

_DeviceInfo _$DeviceInfoFromJson(Map<String, dynamic> json) => _DeviceInfo(
  application: DeviceApplication.fromJson(
    json['application'] as Map<String, dynamic>,
  ),
  colors: DeviceColors.fromJson(json['colors'] as Map<String, dynamic>),
  devicePixelRatio: (json['devicePixelRatio'] as num).toDouble(),
  devices: (json['devices'] as List<dynamic>)
      .map((e) => DeviceData.fromJson(e as Map<String, dynamic>))
      .toList(),
  plugin: DevicePlugin.fromJson(json['plugin'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeviceInfoToJson(_DeviceInfo instance) =>
    <String, dynamic>{
      'application': instance.application,
      'colors': instance.colors,
      'devicePixelRatio': instance.devicePixelRatio,
      'devices': instance.devices,
      'plugin': instance.plugin,
    };

_DeviceApplication _$DeviceApplicationFromJson(Map<String, dynamic> json) =>
    _DeviceApplication(
      font: json['font'] as String,
      language: json['language'] as String,
      platform: json['platform'] as String,
      platformVersion: json['platformVersion'] as String,
      version: json['version'] as String,
    );

Map<String, dynamic> _$DeviceApplicationToJson(_DeviceApplication instance) =>
    <String, dynamic>{
      'font': instance.font,
      'language': instance.language,
      'platform': instance.platform,
      'platformVersion': instance.platformVersion,
      'version': instance.version,
    };

_DeviceColors _$DeviceColorsFromJson(Map<String, dynamic> json) =>
    _DeviceColors(
      buttonMouseOverBackgroundColor:
          json['buttonMouseOverBackgroundColor'] as String?,
      buttonPressedBackgroundColor:
          json['buttonPressedBackgroundColor'] as String?,
      buttonPressedBorderColor: json['buttonPressedBorderColor'] as String?,
      buttonPressedTextColor: json['buttonPressedTextColor'] as String?,
      highlightColor: json['highlightColor'] as String?,
    );

Map<String, dynamic> _$DeviceColorsToJson(
  _DeviceColors instance,
) => <String, dynamic>{
  'buttonMouseOverBackgroundColor': ?instance.buttonMouseOverBackgroundColor,
  'buttonPressedBackgroundColor': ?instance.buttonPressedBackgroundColor,
  'buttonPressedBorderColor': ?instance.buttonPressedBorderColor,
  'buttonPressedTextColor': ?instance.buttonPressedTextColor,
  'highlightColor': ?instance.highlightColor,
};

_DeviceData _$DeviceDataFromJson(Map<String, dynamic> json) => _DeviceData(
  id: json['id'] as String,
  name: json['name'] as String,
  size: DeviceSize.fromJson(json['size'] as Map<String, dynamic>),
  type: $enumDecode(_$DeviceTypeEnumMap, json['type']),
);

Map<String, dynamic> _$DeviceDataToJson(_DeviceData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'size': instance.size,
      'type': _$DeviceTypeEnumMap[instance.type]!,
    };

const _$DeviceTypeEnumMap = {
  DeviceType.streamDeck: 0,
  DeviceType.streamDeckMini: 1,
  DeviceType.streamDeckXL: 2,
  DeviceType.streamDeckMobile: 3,
  DeviceType.corsairGKeys: 4,
  DeviceType.streamDeckPedal: 5,
  DeviceType.corsairVoyager: 6,
  DeviceType.streamDeckPlus: 7,
  DeviceType.scufController: 8,
  DeviceType.streamDeckNeo: 9,
  DeviceType.streamDeckStudio: 10,
  DeviceType.virtualStreamDeck: 11,
  DeviceType.galleon100SD: 12,
  DeviceType.streamDeckPlusXL: 13,
  DeviceType.unknown: -1,
};

_DevicePlugin _$DevicePluginFromJson(Map<String, dynamic> json) =>
    _DevicePlugin(
      uuid: json['uuid'] as String,
      version: json['version'] as String,
    );

Map<String, dynamic> _$DevicePluginToJson(_DevicePlugin instance) =>
    <String, dynamic>{'uuid': instance.uuid, 'version': instance.version};

_DeviceSize _$DeviceSizeFromJson(Map<String, dynamic> json) => _DeviceSize(
  columns: (json['columns'] as num).toInt(),
  rows: (json['rows'] as num).toInt(),
);

Map<String, dynamic> _$DeviceSizeToJson(_DeviceSize instance) =>
    <String, dynamic>{'columns': instance.columns, 'rows': instance.rows};

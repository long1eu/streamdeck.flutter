// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegistrationParameters _$RegistrationParametersFromJson(
  Map<String, dynamic> json,
) => _RegistrationParameters(
  port: (json['port'] as num).toInt(),
  pluginUuid: json['pluginUuid'] as String,
  registerEvent: json['registerEvent'] as String,
  info: RegistrationInfo.fromJson(json['info'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RegistrationParametersToJson(
  _RegistrationParameters instance,
) => <String, dynamic>{
  'port': instance.port,
  'pluginUuid': instance.pluginUuid,
  'registerEvent': instance.registerEvent,
  'info': instance.info,
};

_RegistrationInfo _$RegistrationInfoFromJson(Map<String, dynamic> json) =>
    _RegistrationInfo(
      application: ApplicationInfo.fromJson(
        json['application'] as Map<String, dynamic>,
      ),
      colors: ThemeColors.fromJson(json['colors'] as Map<String, dynamic>),
      devicePixelRatio: (json['devicePixelRatio'] as num).toDouble(),
      devices: (json['devices'] as List<dynamic>)
          .map((e) => DeviceInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      plugin: PluginInfo.fromJson(json['plugin'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegistrationInfoToJson(_RegistrationInfo instance) =>
    <String, dynamic>{
      'application': instance.application,
      'colors': instance.colors,
      'devicePixelRatio': instance.devicePixelRatio,
      'devices': instance.devices,
      'plugin': instance.plugin,
    };

_ApplicationInfo _$ApplicationInfoFromJson(Map<String, dynamic> json) =>
    _ApplicationInfo(
      font: json['font'] as String,
      language: json['language'] as String,
      platform: json['platform'] as String,
      platformVersion: json['platformVersion'] as String,
      version: json['version'] as String,
    );

Map<String, dynamic> _$ApplicationInfoToJson(_ApplicationInfo instance) =>
    <String, dynamic>{
      'font': instance.font,
      'language': instance.language,
      'platform': instance.platform,
      'platformVersion': instance.platformVersion,
      'version': instance.version,
    };

_ThemeColors _$ThemeColorsFromJson(Map<String, dynamic> json) => _ThemeColors(
  buttonMouseOverBackgroundColor:
      json['buttonMouseOverBackgroundColor'] as String?,
  buttonPressedBackgroundColor: json['buttonPressedBackgroundColor'] as String?,
  buttonPressedBorderColor: json['buttonPressedBorderColor'] as String?,
  buttonPressedTextColor: json['buttonPressedTextColor'] as String?,
  highlightColor: json['highlightColor'] as String?,
);

Map<String, dynamic> _$ThemeColorsToJson(
  _ThemeColors instance,
) => <String, dynamic>{
  'buttonMouseOverBackgroundColor': ?instance.buttonMouseOverBackgroundColor,
  'buttonPressedBackgroundColor': ?instance.buttonPressedBackgroundColor,
  'buttonPressedBorderColor': ?instance.buttonPressedBorderColor,
  'buttonPressedTextColor': ?instance.buttonPressedTextColor,
  'highlightColor': ?instance.highlightColor,
};

_DeviceInfo _$DeviceInfoFromJson(Map<String, dynamic> json) => _DeviceInfo(
  id: json['id'] as String,
  name: json['name'] as String,
  size: DeviceSize.fromJson(json['size'] as Map<String, dynamic>),
  type: $enumDecode(
    _$DeviceTypeEnumMap,
    json['type'],
    unknownValue: DeviceType.unknown,
  ),
);

Map<String, dynamic> _$DeviceInfoToJson(_DeviceInfo instance) =>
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

_PluginInfo _$PluginInfoFromJson(Map<String, dynamic> json) => _PluginInfo(
  uuid: json['uuid'] as String,
  version: json['version'] as String,
);

Map<String, dynamic> _$PluginInfoToJson(_PluginInfo instance) =>
    <String, dynamic>{'uuid': instance.uuid, 'version': instance.version};

_DeviceSize _$DeviceSizeFromJson(Map<String, dynamic> json) => _DeviceSize(
  columns: (json['columns'] as num).toInt(),
  rows: (json['rows'] as num).toInt(),
);

Map<String, dynamic> _$DeviceSizeToJson(_DeviceSize instance) =>
    <String, dynamic>{'columns': instance.columns, 'rows': instance.rows};

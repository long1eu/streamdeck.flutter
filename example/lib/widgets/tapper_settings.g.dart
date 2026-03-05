// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tapper_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TapperSettings _$TapperSettingsFromJson(Map<String, dynamic> json) =>
    _TapperSettings(
      remaining: (json['remaining'] as num?)?.toInt() ?? 0,
      usedToday: (json['usedToday'] as num?)?.toInt() ?? 0,
      lastDose: (json['lastDose'] as num?)?.toInt() ?? 25,
      display:
          $enumDecodeNullable(_$DisplayModeEnumMap, json['display']) ??
          DisplayMode.remaining,
    );

Map<String, dynamic> _$TapperSettingsToJson(_TapperSettings instance) =>
    <String, dynamic>{
      'remaining': instance.remaining,
      'usedToday': instance.usedToday,
      'lastDose': instance.lastDose,
      'display': _$DisplayModeEnumMap[instance.display]!,
    };

const _$DisplayModeEnumMap = {
  DisplayMode.remaining: 'remaining',
  DisplayMode.daily: 'daily',
};

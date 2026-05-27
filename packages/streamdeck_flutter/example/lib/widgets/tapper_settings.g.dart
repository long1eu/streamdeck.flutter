// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tapper_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TapperSettings _$TapperSettingsFromJson(
  Map<String, dynamic> json,
) => _TapperSettings(
  remaining: (json['remaining'] as num?)?.toInt() ?? 0,
  usedToday: (json['usedToday'] as num?)?.toInt() ?? 0,
  lastDose: (json['lastDose'] as num?)?.toInt() ?? 25,
  display:
      $enumDecodeNullable(_$DisplayModeEnumMap, json['display']) ??
      DisplayMode.remaining,
  statusUrl: json['statusUrl'] as String? ?? 'https://taper.long1.eu/status',
  logUrl: json['logUrl'] as String? ?? 'https://taper.long1.eu/log',
  maxBackoffSeconds: (json['maxBackoffSeconds'] as num?)?.toInt() ?? 60,
  maxDose: (json['maxDose'] as num?)?.toInt() ?? 100,
  defaultDose: (json['defaultDose'] as num?)?.toInt() ?? 25,
  confirmThreshold: (json['confirmThreshold'] as num?)?.toInt() ?? 80,
  units: json['units'] as String? ?? 'mg',
  bgColor: json['bgColor'] as String? ?? '#263238',
  barStartColorRemaining:
      json['barStartColorRemaining'] as String? ?? '#FF00BF',
  barEndColorRemaining: json['barEndColorRemaining'] as String? ?? '#FF5722',
  barStartColorUsed: json['barStartColorUsed'] as String? ?? '#FFCC00',
  barEndColorUsed: json['barEndColorUsed'] as String? ?? '#00CCFF',
  doseStartColor: json['doseStartColor'] as String? ?? '#42A5F5',
  doseEndColor: json['doseEndColor'] as String? ?? '#1565C0',
);

Map<String, dynamic> _$TapperSettingsToJson(_TapperSettings instance) =>
    <String, dynamic>{
      'remaining': instance.remaining,
      'usedToday': instance.usedToday,
      'lastDose': instance.lastDose,
      'display': _$DisplayModeEnumMap[instance.display]!,
      'statusUrl': instance.statusUrl,
      'logUrl': instance.logUrl,
      'maxBackoffSeconds': instance.maxBackoffSeconds,
      'maxDose': instance.maxDose,
      'defaultDose': instance.defaultDose,
      'confirmThreshold': instance.confirmThreshold,
      'units': instance.units,
      'bgColor': instance.bgColor,
      'barStartColorRemaining': instance.barStartColorRemaining,
      'barEndColorRemaining': instance.barEndColorRemaining,
      'barStartColorUsed': instance.barStartColorUsed,
      'barEndColorUsed': instance.barEndColorUsed,
      'doseStartColor': instance.doseStartColor,
      'doseEndColor': instance.doseEndColor,
    };

const _$DisplayModeEnumMap = {
  DisplayMode.remaining: 'remaining',
  DisplayMode.daily: 'daily',
  DisplayMode.compact: 'compact',
};

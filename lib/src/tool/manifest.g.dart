// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manifest.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Manifest _$ManifestFromJson(Map<String, dynamic> json) => _Manifest(
  uuid: json['UUID'] as String?,
  author: json['Author'] as String?,
  codePath: json['CodePath'] as String?,
  description: json['Description'] as String?,
  icon: json['Icon'] as String?,
  name: json['Name'] as String?,
  version: json['Version'] as String? ?? '0.0.0.1',
  sdkVersion: (json['SDKVersion'] as num?)?.toInt() ?? 1,
  os:
      (json['OS'] as List<dynamic>?)
          ?.map((e) => ManifestOs.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ManifestOs>[],
  software: json['Software'] == null
      ? const ManifestSoftware(minimumVersion: '4.9')
      : ManifestSoftware.fromJson(json['Software'] as Map<String, dynamic>),
  actions:
      (json['Actions'] as List<dynamic>?)
          ?.map((e) => ManifestAction.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  category: json['Category'] as String?,
  categoryIcon: json['CategoryIcon'] as String?,
  codePathMac: json['CodePathMac'] as String?,
  codePathWin: json['CodePathWin'] as String?,
  profiles: (json['Profiles'] as List<dynamic>?)
      ?.map((e) => ManifestProfile.fromJson(e as Map<String, dynamic>))
      .toList(),
  propertyInspectorPath: json['PropertyInspectorPath'] as String?,
  defaultWindowSize: (json['DefaultWindowSize'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  url: json['URL'] as String?,
  applicationsToMonitor: json['ApplicationsToMonitor'] == null
      ? null
      : ManifestApplicationsToMonitor.fromJson(
          json['ApplicationsToMonitor'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ManifestToJson(_Manifest instance) => <String, dynamic>{
  'UUID': ?instance.uuid,
  'Author': ?instance.author,
  'CodePath': ?instance.codePath,
  'Description': ?instance.description,
  'Icon': ?instance.icon,
  'Name': ?instance.name,
  'Version': instance.version,
  'SDKVersion': instance.sdkVersion,
  'OS': instance.os,
  'Software': instance.software,
  'Actions': instance.actions,
  'Category': ?instance.category,
  'CategoryIcon': ?instance.categoryIcon,
  'CodePathMac': ?instance.codePathMac,
  'CodePathWin': ?instance.codePathWin,
  'Profiles': ?instance.profiles,
  'PropertyInspectorPath': ?instance.propertyInspectorPath,
  'DefaultWindowSize': ?instance.defaultWindowSize,
  'URL': ?instance.url,
  'ApplicationsToMonitor': ?instance.applicationsToMonitor,
};

_ManifestOs _$ManifestOsFromJson(Map<String, dynamic> json) => _ManifestOs(
  platform:
      $enumDecodeNullable(_$ManifestPlatformEnumMap, json['Platform']) ??
      ManifestPlatform.mac,
  minimumVersion: json['MinimumVersion'] as String? ?? '10.15',
);

Map<String, dynamic> _$ManifestOsToJson(_ManifestOs instance) =>
    <String, dynamic>{
      'Platform': _$ManifestPlatformEnumMap[instance.platform]!,
      'MinimumVersion': instance.minimumVersion,
    };

const _$ManifestPlatformEnumMap = {
  ManifestPlatform.mac: 'mac',
  ManifestPlatform.windows: 'windows',
};

_ManifestSoftware _$ManifestSoftwareFromJson(Map<String, dynamic> json) =>
    _ManifestSoftware(minimumVersion: json['MinimumVersion'] as String?);

Map<String, dynamic> _$ManifestSoftwareToJson(_ManifestSoftware instance) =>
    <String, dynamic>{'MinimumVersion': ?instance.minimumVersion};

_ManifestAction _$ManifestActionFromJson(Map<String, dynamic> json) =>
    _ManifestAction(
      uuid: json['UUID'] as String?,
      name: json['Name'] as String?,
      icon: json['Icon'] as String?,
      states:
          (json['States'] as List<dynamic>?)
              ?.map(
                (e) => ManifestActionState.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      propertyInspectorPath: json['PropertyInspectorPath'] as String?,
      supportedInMultiActions: json['SupportedInMultiActions'] as bool? ?? true,
      tooltip: json['Tooltip'] as String?,
      disableCaching: json['DisableCaching'] as bool? ?? false,
      disableAutomaticStates: json['DisableAutomaticStates'] as bool? ?? false,
      visibleInActionsList: json['VisibleInActionsList'] as bool? ?? true,
      userTitleEnabled: json['UserTitleEnabled'] as bool? ?? true,
      controllers:
          (json['Controllers'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$ManifestControllerEnumMap, e))
              .toList() ??
          const [ManifestController.keypad],
      encoder: json['Encoder'] == null
          ? null
          : ManifestEncoder.fromJson(json['Encoder'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ManifestActionToJson(_ManifestAction instance) =>
    <String, dynamic>{
      'UUID': ?instance.uuid,
      'Name': ?instance.name,
      'Icon': ?instance.icon,
      'States': instance.states,
      'PropertyInspectorPath': ?instance.propertyInspectorPath,
      'SupportedInMultiActions': instance.supportedInMultiActions,
      'Tooltip': ?instance.tooltip,
      'DisableCaching': instance.disableCaching,
      'DisableAutomaticStates': instance.disableAutomaticStates,
      'VisibleInActionsList': instance.visibleInActionsList,
      'UserTitleEnabled': instance.userTitleEnabled,
      'Controllers': instance.controllers
          .map((e) => _$ManifestControllerEnumMap[e]!)
          .toList(),
      'Encoder': ?instance.encoder,
    };

const _$ManifestControllerEnumMap = {
  ManifestController.keypad: 'Keypad',
  ManifestController.encoder: 'Encoder',
};

_ManifestActionState _$ManifestActionStateFromJson(Map<String, dynamic> json) =>
    _ManifestActionState(
      image: json['Image'] as String?,
      multiActionImage: json['MultiActionImage'] as String?,
      name: json['Name'] as String?,
      title: json['Title'] as String?,
      showTitle: json['ShowTitle'] as String?,
      titleColor: json['TitleColor'] as String?,
      titleAlignment: $enumDecodeNullable(
        _$ManifestTitleAlignmentEnumMap,
        json['TitleAlignment'],
      ),
      fontFamily: json['FontFamily'] as String?,
      fontStyle: $enumDecodeNullable(
        _$ManifestFontStyleEnumMap,
        json['FontStyle'],
      ),
      fontSize: json['FontSize'] as String?,
      fontUnderline: json['FontUnderline'] as bool? ?? false,
    );

Map<String, dynamic> _$ManifestActionStateToJson(
  _ManifestActionState instance,
) => <String, dynamic>{
  'Image': ?instance.image,
  'MultiActionImage': ?instance.multiActionImage,
  'Name': ?instance.name,
  'Title': ?instance.title,
  'ShowTitle': ?instance.showTitle,
  'TitleColor': ?instance.titleColor,
  'TitleAlignment': ?_$ManifestTitleAlignmentEnumMap[instance.titleAlignment],
  'FontFamily': ?instance.fontFamily,
  'FontStyle': ?_$ManifestFontStyleEnumMap[instance.fontStyle],
  'FontSize': ?instance.fontSize,
  'FontUnderline': instance.fontUnderline,
};

const _$ManifestTitleAlignmentEnumMap = {
  ManifestTitleAlignment.top: 'top',
  ManifestTitleAlignment.bottom: 'bottom',
  ManifestTitleAlignment.middle: 'middle',
};

const _$ManifestFontStyleEnumMap = {
  ManifestFontStyle.regular: 'Regular',
  ManifestFontStyle.bold: 'Bold',
  ManifestFontStyle.italic: 'Italic',
  ManifestFontStyle.boldItalic: 'Bold Italic',
};

_ManifestEncoder _$ManifestEncoderFromJson(Map<String, dynamic> json) =>
    _ManifestEncoder(
      background: json['background'] as String?,
      icon: json['Icon'] as String?,
      layout: json['layout'] as String?,
      stackColor: json['StackColor'] as String?,
      triggerDescription: json['TriggerDescription'] == null
          ? null
          : ManifestTriggerDescription.fromJson(
              json['TriggerDescription'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ManifestEncoderToJson(_ManifestEncoder instance) =>
    <String, dynamic>{
      'background': ?instance.background,
      'Icon': ?instance.icon,
      'layout': ?instance.layout,
      'StackColor': ?instance.stackColor,
      'TriggerDescription': ?instance.triggerDescription,
    };

_ManifestTriggerDescription _$ManifestTriggerDescriptionFromJson(
  Map<String, dynamic> json,
) => _ManifestTriggerDescription(
  rotate: json['Rotate'] as String?,
  push: json['Push'] as String?,
  touch: json['Touch'] as String?,
  longTouch: json['LongTouch'] as String?,
);

Map<String, dynamic> _$ManifestTriggerDescriptionToJson(
  _ManifestTriggerDescription instance,
) => <String, dynamic>{
  'Rotate': ?instance.rotate,
  'Push': ?instance.push,
  'Touch': ?instance.touch,
  'LongTouch': ?instance.longTouch,
};

_ManifestProfile _$ManifestProfileFromJson(Map<String, dynamic> json) =>
    _ManifestProfile(
      name: json['Name'] as String?,
      deviceType: (json['DeviceType'] as num?)?.toInt(),
      readonly: json['Readonly'] as bool? ?? false,
      dontAutoSwitchWhenInstalled:
          json['DontAutoSwitchWhenInstalled'] as bool? ?? false,
    );

Map<String, dynamic> _$ManifestProfileToJson(_ManifestProfile instance) =>
    <String, dynamic>{
      'Name': ?instance.name,
      'DeviceType': ?instance.deviceType,
      'Readonly': instance.readonly,
      'DontAutoSwitchWhenInstalled': instance.dontAutoSwitchWhenInstalled,
    };

_ManifestApplicationsToMonitor _$ManifestApplicationsToMonitorFromJson(
  Map<String, dynamic> json,
) => _ManifestApplicationsToMonitor(
  mac:
      (json['mac'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  windows:
      (json['windows'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$ManifestApplicationsToMonitorToJson(
  _ManifestApplicationsToMonitor instance,
) => <String, dynamic>{'mac': instance.mac, 'windows': instance.windows};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'streamdeck_flutter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceConnection _$DeviceConnectionFromJson(Map<String, dynamic> json) =>
    _DeviceConnection(
      port: (json['port'] as num).toInt(),
      uuid: json['uuid'] as String,
      registerEvent: json['registerEvent'] as String,
      info: json['info'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$DeviceConnectionToJson(_DeviceConnection instance) =>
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
  state: (json['state'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ActionInfoToJson(_ActionInfo instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': _contextPayloadConverter.toJson(instance.payload),
      'type': _$ActionTypeEnumMap[instance.type]!,
      'settings': instance.settings,
      'state': instance.state,
    };

const _$ActionTypeEnumMap = {
  ActionType.keypad: 'Keypad',
  ActionType.encoder: 'Encoder',
};

_PluginManifest _$PluginManifestFromJson(Map<String, dynamic> json) =>
    _PluginManifest(
      uuid: json['UUID'] as String,
      name: json['Name'] as String,
      description: json['Description'] as String,
      icon: json['Icon'] as String,
      version: json['Version'] as String,
      sdkVersion: (json['SDKVersion'] as num?)?.toInt() ?? 2,
      codePath: json['CodePath'] as String,
      actions: (json['Actions'] as List<dynamic>)
          .map((e) => ManifestAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      os: (json['OS'] as List<dynamic>)
          .map((e) => ManifestOS.fromJson(e as Map<String, dynamic>))
          .toList(),
      software: ManifestSoftware.fromJson(
        json['Software'] as Map<String, dynamic>,
      ),
      author: json['Author'] as String?,
      codePathMac: json['CodePathMac'] as String?,
      codePathWin: json['CodePathWin'] as String?,
      category: json['Category'] as String?,
      categoryIcon: json['CategoryIcon'] as String?,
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
      profiles: (json['Profiles'] as List<dynamic>?)
          ?.map((e) => ManifestProfile.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PluginManifestToJson(_PluginManifest instance) =>
    <String, dynamic>{
      'UUID': instance.uuid,
      'Name': instance.name,
      'Description': instance.description,
      'Icon': instance.icon,
      'Version': instance.version,
      'SDKVersion': instance.sdkVersion,
      'CodePath': instance.codePath,
      'Actions': instance.actions,
      'OS': instance.os,
      'Software': instance.software,
      'Author': ?instance.author,
      'CodePathMac': ?instance.codePathMac,
      'CodePathWin': ?instance.codePathWin,
      'Category': ?instance.category,
      'CategoryIcon': ?instance.categoryIcon,
      'PropertyInspectorPath': ?instance.propertyInspectorPath,
      'DefaultWindowSize': ?instance.defaultWindowSize,
      'URL': ?instance.url,
      'ApplicationsToMonitor': ?instance.applicationsToMonitor,
      'Profiles': ?instance.profiles,
    };

_ManifestAction _$ManifestActionFromJson(Map<String, dynamic> json) =>
    _ManifestAction(
      id: json['UUID'] as String,
      name: json['Name'] as String,
      states: (json['States'] as List<dynamic>)
          .map((e) => ManifestState.fromJson(e as Map<String, dynamic>))
          .toList(),
      icon: json['Icon'] as String?,
      tooltip: json['Tooltip'] as String?,
      controllers:
          (json['Controllers'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$ControllerTypeEnumMap, e))
              .toList() ??
          const [ControllerType.keypad, ControllerType.encoder],
      propertyInspectorPath: json['PropertyInspectorPath'] as String?,
      supportedInMultiActions: json['SupportedInMultiActions'] as bool? ?? true,
      disableCaching: json['DisableCaching'] as bool? ?? false,
      disableAutomaticStates: json['DisableAutomaticStates'] as bool? ?? false,
      visibleInActionsList: json['VisibleInActionsList'] as bool? ?? true,
      userTitleEnabled: json['UserTitleEnabled'] as bool? ?? true,
      encoder: json['Encoder'] == null
          ? null
          : ManifestEncoder.fromJson(json['Encoder'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ManifestActionToJson(_ManifestAction instance) =>
    <String, dynamic>{
      'UUID': instance.id,
      'Name': instance.name,
      'States': instance.states,
      'Icon': ?instance.icon,
      'Tooltip': ?instance.tooltip,
      'Controllers': instance.controllers
          .map((e) => _$ControllerTypeEnumMap[e]!)
          .toList(),
      'PropertyInspectorPath': ?instance.propertyInspectorPath,
      'SupportedInMultiActions': instance.supportedInMultiActions,
      'DisableCaching': instance.disableCaching,
      'DisableAutomaticStates': instance.disableAutomaticStates,
      'VisibleInActionsList': instance.visibleInActionsList,
      'UserTitleEnabled': instance.userTitleEnabled,
      'Encoder': ?instance.encoder,
    };

const _$ControllerTypeEnumMap = {
  ControllerType.keypad: 'Keypad',
  ControllerType.encoder: 'Encoder',
};

_ManifestState _$ManifestStateFromJson(Map<String, dynamic> json) =>
    _ManifestState(
      image: json['Image'] as String,
      multiActionImage: json['MultiActionImage'] as String?,
      name: json['Name'] as String?,
      title: json['Title'] as String?,
      showTitle: json['ShowTitle'] as String?,
      titleColor: json['TitleColor'] as String?,
      titleAlignment: json['TitleAlignment'] as String?,
      fontFamily: json['FontFamily'] as String?,
      fontStyle: json['FontStyle'] as String?,
      fontSize: json['FontSize'] as String?,
      fontUnderline: json['FontUnderline'] as bool? ?? false,
    );

Map<String, dynamic> _$ManifestStateToJson(_ManifestState instance) =>
    <String, dynamic>{
      'Image': instance.image,
      'MultiActionImage': ?instance.multiActionImage,
      'Name': ?instance.name,
      'Title': ?instance.title,
      'ShowTitle': ?instance.showTitle,
      'TitleColor': ?instance.titleColor,
      'TitleAlignment': ?instance.titleAlignment,
      'FontFamily': ?instance.fontFamily,
      'FontStyle': ?instance.fontStyle,
      'FontSize': ?instance.fontSize,
      'FontUnderline': instance.fontUnderline,
    };

_ManifestEncoder _$ManifestEncoderFromJson(Map<String, dynamic> json) =>
    _ManifestEncoder(
      layout: json['layout'] as String? ?? 'assets/layouts/canvas.json',
      background: json['background'] as String?,
      icon: json['Icon'] as String?,
      stackColor: json['StackColor'] as String?,
      triggerDescription: json['TriggerDescription'] == null
          ? null
          : ManifestTriggerDescription.fromJson(
              json['TriggerDescription'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ManifestEncoderToJson(_ManifestEncoder instance) =>
    <String, dynamic>{
      'layout': instance.layout,
      'background': ?instance.background,
      'Icon': ?instance.icon,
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

_ManifestOS _$ManifestOSFromJson(Map<String, dynamic> json) => _ManifestOS(
  platform: json['Platform'] as String,
  minimumVersion: json['MinimumVersion'] as String,
);

Map<String, dynamic> _$ManifestOSToJson(_ManifestOS instance) =>
    <String, dynamic>{
      'Platform': instance.platform,
      'MinimumVersion': instance.minimumVersion,
    };

_ManifestSoftware _$ManifestSoftwareFromJson(Map<String, dynamic> json) =>
    _ManifestSoftware(minimumVersion: json['MinimumVersion'] as String?);

Map<String, dynamic> _$ManifestSoftwareToJson(_ManifestSoftware instance) =>
    <String, dynamic>{'MinimumVersion': ?instance.minimumVersion};

_ManifestApplicationsToMonitor _$ManifestApplicationsToMonitorFromJson(
  Map<String, dynamic> json,
) => _ManifestApplicationsToMonitor(
  mac: (json['mac'] as List<dynamic>?)?.map((e) => e as String).toList(),
  windows: (json['windows'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ManifestApplicationsToMonitorToJson(
  _ManifestApplicationsToMonitor instance,
) => <String, dynamic>{'mac': ?instance.mac, 'windows': ?instance.windows};

_ManifestProfile _$ManifestProfileFromJson(Map<String, dynamic> json) =>
    _ManifestProfile(
      name: json['Name'] as String,
      deviceType: (json['DeviceType'] as num).toInt(),
      readonly: json['Readonly'] as bool? ?? false,
      dontAutoSwitchWhenInstalled:
          json['DontAutoSwitchWhenInstalled'] as bool? ?? false,
    );

Map<String, dynamic> _$ManifestProfileToJson(_ManifestProfile instance) =>
    <String, dynamic>{
      'Name': instance.name,
      'DeviceType': instance.deviceType,
      'Readonly': instance.readonly,
      'DontAutoSwitchWhenInstalled': instance.dontAutoSwitchWhenInstalled,
    };

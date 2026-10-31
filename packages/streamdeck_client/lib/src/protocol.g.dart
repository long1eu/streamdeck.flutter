// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'protocol.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WillAppearEvent _$WillAppearEventFromJson(Map<String, dynamic> json) =>
    _WillAppearEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WillAppearEventToJson(_WillAppearEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_WillDisappearEvent _$WillDisappearEventFromJson(Map<String, dynamic> json) =>
    _WillDisappearEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WillDisappearEventToJson(_WillDisappearEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_DidReceiveSettingsEvent _$DidReceiveSettingsEventFromJson(
  Map<String, dynamic> json,
) => _DidReceiveSettingsEvent(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DidReceiveSettingsEventToJson(
  _DidReceiveSettingsEvent instance,
) => <String, dynamic>{
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
  'payload': instance.payload,
};

_KeyDownEvent _$KeyDownEventFromJson(Map<String, dynamic> json) =>
    _KeyDownEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: KeyPayload.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KeyDownEventToJson(_KeyDownEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_KeyUpEvent _$KeyUpEventFromJson(Map<String, dynamic> json) => _KeyUpEvent(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: KeyPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$KeyUpEventToJson(_KeyUpEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_DialRotateEvent _$DialRotateEventFromJson(Map<String, dynamic> json) =>
    _DialRotateEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: DialRotatePayload.fromJson(
        json['payload'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$DialRotateEventToJson(_DialRotateEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_DialDownEvent _$DialDownEventFromJson(Map<String, dynamic> json) =>
    _DialDownEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: DialPressPayload.fromJson(
        json['payload'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$DialDownEventToJson(_DialDownEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_DialUpEvent _$DialUpEventFromJson(Map<String, dynamic> json) => _DialUpEvent(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: DialPressPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DialUpEventToJson(_DialUpEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_TouchTapEvent _$TouchTapEventFromJson(Map<String, dynamic> json) =>
    _TouchTapEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
      payload: TouchTapPayload.fromJson(
        json['payload'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$TouchTapEventToJson(_TouchTapEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_TitleParametersDidChangeEvent _$TitleParametersDidChangeEventFromJson(
  Map<String, dynamic> json,
) => _TitleParametersDidChangeEvent(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: TitleParametersDidChangePayload.fromJson(
    json['payload'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TitleParametersDidChangeEventToJson(
  _TitleParametersDidChangeEvent instance,
) => <String, dynamic>{
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
  'payload': instance.payload,
};

_PropertyInspectorDidAppearEvent _$PropertyInspectorDidAppearEventFromJson(
  Map<String, dynamic> json,
) => _PropertyInspectorDidAppearEvent(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
);

Map<String, dynamic> _$PropertyInspectorDidAppearEventToJson(
  _PropertyInspectorDidAppearEvent instance,
) => <String, dynamic>{
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
};

_PropertyInspectorDidDisappearEvent
_$PropertyInspectorDidDisappearEventFromJson(Map<String, dynamic> json) =>
    _PropertyInspectorDidDisappearEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      device: json['device'] as String,
    );

Map<String, dynamic> _$PropertyInspectorDidDisappearEventToJson(
  _PropertyInspectorDidDisappearEvent instance,
) => <String, dynamic>{
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
};

_DidReceiveResourcesEvent _$DidReceiveResourcesEventFromJson(
  Map<String, dynamic> json,
) => _DidReceiveResourcesEvent(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DidReceiveResourcesEventToJson(
  _DidReceiveResourcesEvent instance,
) => <String, dynamic>{
  'action': instance.action,
  'context': instance.context,
  'device': instance.device,
  'payload': instance.payload,
};

_ApplicationDidLaunchEvent _$ApplicationDidLaunchEventFromJson(
  Map<String, dynamic> json,
) => _ApplicationDidLaunchEvent(
  payload: ApplicationPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApplicationDidLaunchEventToJson(
  _ApplicationDidLaunchEvent instance,
) => <String, dynamic>{'payload': instance.payload};

_ApplicationDidTerminateEvent _$ApplicationDidTerminateEventFromJson(
  Map<String, dynamic> json,
) => _ApplicationDidTerminateEvent(
  payload: ApplicationPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApplicationDidTerminateEventToJson(
  _ApplicationDidTerminateEvent instance,
) => <String, dynamic>{'payload': instance.payload};

_DeviceDidConnectEvent _$DeviceDidConnectEventFromJson(
  Map<String, dynamic> json,
) => _DeviceDidConnectEvent(
  device: json['device'] as String,
  deviceInfo: json['deviceInfo'] as Map<String, dynamic>,
);

Map<String, dynamic> _$DeviceDidConnectEventToJson(
  _DeviceDidConnectEvent instance,
) => <String, dynamic>{
  'device': instance.device,
  'deviceInfo': instance.deviceInfo,
};

_DeviceDidDisconnectEvent _$DeviceDidDisconnectEventFromJson(
  Map<String, dynamic> json,
) => _DeviceDidDisconnectEvent(device: json['device'] as String);

Map<String, dynamic> _$DeviceDidDisconnectEventToJson(
  _DeviceDidDisconnectEvent instance,
) => <String, dynamic>{'device': instance.device};

_DeviceDidChangeEvent _$DeviceDidChangeEventFromJson(
  Map<String, dynamic> json,
) => _DeviceDidChangeEvent(
  device: json['device'] as String,
  deviceInfo: json['deviceInfo'] as Map<String, dynamic>,
);

Map<String, dynamic> _$DeviceDidChangeEventToJson(
  _DeviceDidChangeEvent instance,
) => <String, dynamic>{
  'device': instance.device,
  'deviceInfo': instance.deviceInfo,
};

_DidReceiveGlobalSettingsEvent _$DidReceiveGlobalSettingsEventFromJson(
  Map<String, dynamic> json,
) => _DidReceiveGlobalSettingsEvent(
  payload: json['payload'] as Map<String, dynamic>,
);

Map<String, dynamic> _$DidReceiveGlobalSettingsEventToJson(
  _DidReceiveGlobalSettingsEvent instance,
) => <String, dynamic>{'payload': instance.payload};

_SendToPluginEvent _$SendToPluginEventFromJson(Map<String, dynamic> json) =>
    _SendToPluginEvent(
      action: json['action'] as String,
      context: json['context'] as String,
      payload: json['payload'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$SendToPluginEventToJson(_SendToPluginEvent instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'payload': instance.payload,
    };

_SystemDidWakeUpEvent _$SystemDidWakeUpEventFromJson(
  Map<String, dynamic> json,
) => _SystemDidWakeUpEvent();

Map<String, dynamic> _$SystemDidWakeUpEventToJson(
  _SystemDidWakeUpEvent instance,
) => <String, dynamic>{};

_DidReceiveDeepLinkEvent _$DidReceiveDeepLinkEventFromJson(
  Map<String, dynamic> json,
) => _DidReceiveDeepLinkEvent(payload: json['payload'] as Map<String, dynamic>);

Map<String, dynamic> _$DidReceiveDeepLinkEventToJson(
  _DidReceiveDeepLinkEvent instance,
) => <String, dynamic>{'payload': instance.payload};

_DidReceiveSecretsEvent _$DidReceiveSecretsEventFromJson(
  Map<String, dynamic> json,
) => _DidReceiveSecretsEvent(payload: json['payload'] as Map<String, dynamic>);

Map<String, dynamic> _$DidReceiveSecretsEventToJson(
  _DidReceiveSecretsEvent instance,
) => <String, dynamic>{'payload': instance.payload};

_ActionInfo _$ActionInfoFromJson(Map<String, dynamic> json) => _ActionInfo(
  action: json['action'] as String,
  context: json['context'] as String,
  device: json['device'] as String,
  payload: ActionPayload.fromJson(json['payload'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActionInfoToJson(_ActionInfo instance) =>
    <String, dynamic>{
      'action': instance.action,
      'context': instance.context,
      'device': instance.device,
      'payload': instance.payload,
    };

_Coordinates _$CoordinatesFromJson(Map<String, dynamic> json) => _Coordinates(
  column: (json['column'] as num).toInt(),
  row: (json['row'] as num).toInt(),
);

Map<String, dynamic> _$CoordinatesToJson(_Coordinates instance) =>
    <String, dynamic>{'column': instance.column, 'row': instance.row};

_ActionPayload _$ActionPayloadFromJson(Map<String, dynamic> json) =>
    _ActionPayload(
      settings: json['settings'] as Map<String, dynamic>? ?? const {},
      coordinates: Coordinates.fromJson(
        json['coordinates'] as Map<String, dynamic>,
      ),
      state: (json['state'] as num?)?.toInt() ?? 0,
      isInMultiAction: json['isInMultiAction'] as bool? ?? false,
      controller: $enumDecodeNullable(_$ControllerEnumMap, json['controller']),
      resources:
          (json['resources'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
    );

Map<String, dynamic> _$ActionPayloadToJson(_ActionPayload instance) =>
    <String, dynamic>{
      'settings': instance.settings,
      'coordinates': instance.coordinates,
      'state': instance.state,
      'isInMultiAction': instance.isInMultiAction,
      'controller': ?_$ControllerEnumMap[instance.controller],
      'resources': instance.resources,
    };

const _$ControllerEnumMap = {
  Controller.keypad: 'Keypad',
  Controller.encoder: 'Encoder',
};

_KeyPayload _$KeyPayloadFromJson(Map<String, dynamic> json) => _KeyPayload(
  settings: json['settings'] as Map<String, dynamic>? ?? const {},
  coordinates: Coordinates.fromJson(
    json['coordinates'] as Map<String, dynamic>,
  ),
  state: (json['state'] as num?)?.toInt(),
  isInMultiAction: json['isInMultiAction'] as bool? ?? false,
  controller: json['controller'] as String?,
  userDesiredState: (json['userDesiredState'] as num?)?.toInt(),
);

Map<String, dynamic> _$KeyPayloadToJson(_KeyPayload instance) =>
    <String, dynamic>{
      'settings': instance.settings,
      'coordinates': instance.coordinates,
      'state': ?instance.state,
      'isInMultiAction': instance.isInMultiAction,
      'controller': ?instance.controller,
      'userDesiredState': ?instance.userDesiredState,
    };

_DialPressPayload _$DialPressPayloadFromJson(Map<String, dynamic> json) =>
    _DialPressPayload(
      settings: json['settings'] as Map<String, dynamic>? ?? const {},
      coordinates: Coordinates.fromJson(
        json['coordinates'] as Map<String, dynamic>,
      ),
      pressed: json['pressed'] as bool? ?? false,
      controller: json['controller'] as String?,
    );

Map<String, dynamic> _$DialPressPayloadToJson(_DialPressPayload instance) =>
    <String, dynamic>{
      'settings': instance.settings,
      'coordinates': instance.coordinates,
      'pressed': instance.pressed,
      'controller': ?instance.controller,
    };

_DialRotatePayload _$DialRotatePayloadFromJson(Map<String, dynamic> json) =>
    _DialRotatePayload(
      settings: json['settings'] as Map<String, dynamic>? ?? const {},
      coordinates: Coordinates.fromJson(
        json['coordinates'] as Map<String, dynamic>,
      ),
      ticks: (json['ticks'] as num).toInt(),
      pressed: json['pressed'] as bool? ?? false,
      controller: json['controller'] as String?,
    );

Map<String, dynamic> _$DialRotatePayloadToJson(_DialRotatePayload instance) =>
    <String, dynamic>{
      'settings': instance.settings,
      'coordinates': instance.coordinates,
      'ticks': instance.ticks,
      'pressed': instance.pressed,
      'controller': ?instance.controller,
    };

_TouchTapPayload _$TouchTapPayloadFromJson(Map<String, dynamic> json) =>
    _TouchTapPayload(
      settings: json['settings'] as Map<String, dynamic>? ?? const {},
      coordinates: Coordinates.fromJson(
        json['coordinates'] as Map<String, dynamic>,
      ),
      tapPos: (json['tapPos'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      hold: json['hold'] as bool? ?? false,
      controller: json['controller'] as String?,
    );

Map<String, dynamic> _$TouchTapPayloadToJson(_TouchTapPayload instance) =>
    <String, dynamic>{
      'settings': instance.settings,
      'coordinates': instance.coordinates,
      'tapPos': instance.tapPos,
      'hold': instance.hold,
      'controller': ?instance.controller,
    };

_ApplicationPayload _$ApplicationPayloadFromJson(Map<String, dynamic> json) =>
    _ApplicationPayload(application: json['application'] as String);

Map<String, dynamic> _$ApplicationPayloadToJson(_ApplicationPayload instance) =>
    <String, dynamic>{'application': instance.application};

_TitleParametersDidChangePayload _$TitleParametersDidChangePayloadFromJson(
  Map<String, dynamic> json,
) => _TitleParametersDidChangePayload(
  settings: json['settings'] as Map<String, dynamic>? ?? const {},
  coordinates: Coordinates.fromJson(
    json['coordinates'] as Map<String, dynamic>,
  ),
  state: (json['state'] as num?)?.toInt(),
  controller: json['controller'] as String?,
  title: json['title'] as String? ?? '',
  titleParameters: TitleParameters.fromJson(
    json['titleParameters'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TitleParametersDidChangePayloadToJson(
  _TitleParametersDidChangePayload instance,
) => <String, dynamic>{
  'settings': instance.settings,
  'coordinates': instance.coordinates,
  'state': ?instance.state,
  'controller': ?instance.controller,
  'title': instance.title,
  'titleParameters': instance.titleParameters,
};

_TitleParameters _$TitleParametersFromJson(Map<String, dynamic> json) =>
    _TitleParameters(
      fontFamily: json['fontFamily'] as String? ?? '',
      fontSize: (json['fontSize'] as num?)?.toInt() ?? 12,
      fontStyle: json['fontStyle'] as String? ?? '',
      fontUnderline: json['fontUnderline'] as bool? ?? false,
      showTitle: json['showTitle'] as bool? ?? true,
      titleAlignment: json['titleAlignment'] as String? ?? 'middle',
      titleColor: json['titleColor'] as String? ?? '#ffffff',
    );

Map<String, dynamic> _$TitleParametersToJson(_TitleParameters instance) =>
    <String, dynamic>{
      'fontFamily': instance.fontFamily,
      'fontSize': instance.fontSize,
      'fontStyle': instance.fontStyle,
      'fontUnderline': instance.fontUnderline,
      'showTitle': instance.showTitle,
      'titleAlignment': instance.titleAlignment,
      'titleColor': instance.titleColor,
    };

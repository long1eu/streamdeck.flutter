import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'connection.freezed.dart';
part 'connection.g.dart';

@freezed
sealed class ConnectionInfo with _$ConnectionInfo {
  const factory ConnectionInfo({
    required int port,
    required String uuid,
    required String registerEvent,
    required DeviceInfo info,
  }) = _ConnectionInfo;

  factory ConnectionInfo.fromArgs(List<String> args) {
    int? port;
    String? uuid;
    String? registerEvent;
    Map<String, dynamic>? infoJson;

    for (var i = 0; i < args.length; i++) {
      switch (args[i]) {
        case '-port':
          if (++i >= args.length) {
            throw ArgumentError('Missing value for -port');
          }
          port = int.parse(args[i]);
        case '-pluginUUID':
          if (++i >= args.length) {
            throw ArgumentError('Missing value for -pluginUUID');
          }
          uuid = args[i];
        case '-registerEvent':
          if (++i >= args.length) {
            throw ArgumentError('Missing value for -registerEvent');
          }
          registerEvent = args[i];
        case '-info':
          if (++i >= args.length) {
            throw ArgumentError('Missing value for -info');
          }
          infoJson = jsonDecode(args[i]) as Map<String, dynamic>;
      }
    }

    if (port == null || uuid == null || registerEvent == null || infoJson == null) {
      throw ArgumentError('Missing required arguments');
    }

    return ConnectionInfo(port: port, uuid: uuid, registerEvent: registerEvent, info: DeviceInfo.fromJson(infoJson));
  }

  factory ConnectionInfo.fromJson(Map<String, dynamic> json) => _$ConnectionInfoFromJson(json);
}

@freezed
sealed class DeviceInfo with _$DeviceInfo {
  const factory DeviceInfo({
    required DeviceApplication application,
    required DeviceColors colors,
    required double devicePixelRatio,
    required List<DeviceData> devices,
    required DevicePlugin plugin,
  }) = _DeviceInfo;

  factory DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);
}

@freezed
sealed class DeviceApplication with _$DeviceApplication {
  const factory DeviceApplication({
    required String font,
    required String language,
    required String platform,
    required String platformVersion,
    required String version,
  }) = _DeviceApplication;

  factory DeviceApplication.fromJson(Map<String, dynamic> json) => _$DeviceApplicationFromJson(json);
}

@freezed
sealed class DeviceColors with _$DeviceColors {
  const factory DeviceColors({
    String? buttonMouseOverBackgroundColor,
    String? buttonPressedBackgroundColor,
    String? buttonPressedBorderColor,
    String? buttonPressedTextColor,
    String? highlightColor,
  }) = _DeviceColors;

  factory DeviceColors.fromJson(Map<String, dynamic> json) => _$DeviceColorsFromJson(json);
}

@freezed
sealed class DeviceData with _$DeviceData {
  const factory DeviceData({
    required String id,
    required String name,
    required DeviceSize size,
    // The Stream Deck app reports newer device types this enum predates
    // (e.g. "MCP Actions", type 14). Decode unknowns to `unknown` so a single
    // unrecognized device can't crash plugin startup in `fromArgs`.
    @JsonKey(unknownEnumValue: DeviceType.unknown) required DeviceType type,
  }) = _DeviceData;

  factory DeviceData.fromJson(Map<String, dynamic> json) => _$DeviceDataFromJson(json);

  const DeviceData._();
}

@freezed
sealed class DevicePlugin with _$DevicePlugin {
  const factory DevicePlugin({required String uuid, required String version}) = _DevicePlugin;

  factory DevicePlugin.fromJson(Map<String, dynamic> json) => _$DevicePluginFromJson(json);
}

@JsonEnum(valueField: 'id')
enum DeviceType {
  streamDeck(0, 'Stream Deck'),
  streamDeckMini(1, 'Stream Deck Mini'),
  streamDeckXL(2, 'Stream Deck XL'),
  streamDeckMobile(3, 'Stream Deck Mobile'),
  corsairGKeys(4, 'Corsair GKeys'),
  streamDeckPedal(5, 'Stream Deck Pedal'),
  corsairVoyager(6, 'Corsair Voyager'),
  streamDeckPlus(7, 'Stream Deck +'),
  scufController(8, 'SCUF Controller'),
  streamDeckNeo(9, 'Stream Deck Neo'),
  streamDeckStudio(10, 'Stream Deck Studio'),
  virtualStreamDeck(11, 'Virtual Stream Deck'),
  galleon100SD(12, 'Galleon 100 SD'),
  streamDeckPlusXL(13, 'Stream Deck + XL'),
  unknown(-1, 'Unknown');

  const DeviceType(this.id, this.label);

  final int id;
  final String label;

  static DeviceType fromId(int id) {
    return DeviceType.values.firstWhere((t) => t.id == id, orElse: () => DeviceType.unknown);
  }
}

@freezed
sealed class DeviceSize with _$DeviceSize {
  const factory DeviceSize({required int columns, required int rows}) = _DeviceSize;

  factory DeviceSize.fromJson(Map<String, dynamic> json) => _$DeviceSizeFromJson(json);
}

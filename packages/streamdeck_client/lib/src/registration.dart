import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'registration.freezed.dart';
part 'registration.g.dart';

/// The arguments the Stream Deck app launches a plugin with.
@freezed
sealed class RegistrationParameters with _$RegistrationParameters {
  const factory RegistrationParameters({
    required int port,

    /// The `-pluginUUID` argument: an opaque value for this launch that
    /// identifies the plugin on the socket. Not the manifest's UUID, which is
    /// in [RegistrationInfo.plugin].
    required String pluginUuid,
    required String registerEvent,
    required RegistrationInfo info,
  }) = _RegistrationParameters;

  factory RegistrationParameters.fromArgs(List<String> args) {
    int? port;
    String? pluginUuid;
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
          pluginUuid = args[i];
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

    if (port == null || pluginUuid == null || registerEvent == null || infoJson == null) {
      throw ArgumentError('Missing required arguments');
    }

    return RegistrationParameters(
      port: port,
      pluginUuid: pluginUuid,
      registerEvent: registerEvent,
      info: RegistrationInfo.fromJson(infoJson),
    );
  }

  factory RegistrationParameters.fromJson(Map<String, dynamic> json) => _$RegistrationParametersFromJson(json);
}

@freezed
sealed class RegistrationInfo with _$RegistrationInfo {
  const factory RegistrationInfo({
    required ApplicationInfo application,
    required ThemeColors colors,
    required double devicePixelRatio,
    required List<DeviceInfo> devices,
    required PluginInfo plugin,
  }) = _RegistrationInfo;

  factory RegistrationInfo.fromJson(Map<String, dynamic> json) => _$RegistrationInfoFromJson(json);
}

@freezed
sealed class ApplicationInfo with _$ApplicationInfo {
  const factory ApplicationInfo({
    required String font,
    required String language,
    required String platform,
    required String platformVersion,
    required String version,
  }) = _ApplicationInfo;

  factory ApplicationInfo.fromJson(Map<String, dynamic> json) => _$ApplicationInfoFromJson(json);
}

@freezed
sealed class ThemeColors with _$ThemeColors {
  const factory ThemeColors({
    String? buttonMouseOverBackgroundColor,
    String? buttonPressedBackgroundColor,
    String? buttonPressedBorderColor,
    String? buttonPressedTextColor,
    String? highlightColor,
  }) = _ThemeColors;

  factory ThemeColors.fromJson(Map<String, dynamic> json) => _$ThemeColorsFromJson(json);
}

@freezed
sealed class DeviceInfo with _$DeviceInfo {
  const factory DeviceInfo({
    required String id,
    required String name,
    required DeviceSize size,
    // The Stream Deck app reports newer device types this enum predates
    // (e.g. "MCP Actions", type 14). Decode unknowns to `unknown` so a single
    // unrecognized device can't crash plugin startup in `fromArgs`.
    @JsonKey(unknownEnumValue: DeviceType.unknown) required DeviceType type,
  }) = _DeviceInfo;

  factory DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);

  const DeviceInfo._();
}

@freezed
sealed class PluginInfo with _$PluginInfo {
  const factory PluginInfo({required String uuid, required String version}) = _PluginInfo;

  factory PluginInfo.fromJson(Map<String, dynamic> json) => _$PluginInfoFromJson(json);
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

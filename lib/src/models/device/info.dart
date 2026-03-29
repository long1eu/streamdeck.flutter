part of '../../../../streamdeck_flutter.dart';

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
    return DeviceType.values.firstWhere(
      (t) => t.id == id,
      orElse: () => DeviceType.unknown,
    );
  }
}

@freezed
sealed class DeviceSize with _$DeviceSize {
  const factory DeviceSize({required int columns, required int rows}) = _DeviceSize;

  factory DeviceSize.fromJson(Map<String, dynamic> json) => _$DeviceSizeFromJson(json);
}

@freezed
sealed class DevicePlugin with _$DevicePlugin {
  const factory DevicePlugin({required String uuid, required String version}) = _DevicePlugin;

  factory DevicePlugin.fromJson(Map<String, dynamic> json) => _$DevicePluginFromJson(json);
}

part of '../../streamdeck_flutter.dart';

@freezed
sealed class DeviceConnection with _$DeviceConnection {
  const factory DeviceConnection({
    required int port,
    required String uuid,
    required String registerEvent,
    required Map<String, dynamic> info,
  }) = _DeviceConnection;

  factory DeviceConnection.fromArgs(List<String> args) {
    int? port;
    String? uuid;
    String? registerEvent;
    Map<String, dynamic>? info;

    for (var i = 0; i < args.length; i++) {
      switch (args[i]) {
        case '-port':
          if (++i >= args.length) throw ArgumentError('Missing value for -port');
          port = int.parse(args[i]);
        case '-pluginUUID':
          if (++i >= args.length) throw ArgumentError('Missing value for -pluginUUID');
          uuid = args[i];
        case '-registerEvent':
          if (++i >= args.length) throw ArgumentError('Missing value for -registerEvent');
          registerEvent = args[i];
        case '-info':
          if (++i >= args.length) throw ArgumentError('Missing value for -info');
          info = jsonDecode(args[i]) as Map<String, dynamic>;
      }
    }

    if (port == null || uuid == null || registerEvent == null || info == null) {
      throw ArgumentError('Missing required arguments');
    }

    return DeviceConnection(port: port, uuid: uuid, registerEvent: registerEvent, info: info);
  }

  factory DeviceConnection.fromJson(Map<String, dynamic> json) => _$DeviceConnectionFromJson(json);
}

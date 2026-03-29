part of '../streamdeck_flutter.dart';

enum ActionType {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
}

@freezed
sealed class PluginSetup with _$PluginSetup {
  const factory PluginSetup({
    required int port,
    required String uuid,
    required String registerEvent,
    required Map<String, dynamic> info,
  }) = _PluginSetup;

  factory PluginSetup.fromArgs(List<String> args) {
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

    return PluginSetup(port: port, uuid: uuid, registerEvent: registerEvent, info: info);
  }

  factory PluginSetup.fromJson(Map<String, dynamic> json) => _$PluginSetupFromJson(json);
}

@freezed
sealed class ActionFrame with _$ActionFrame {
  const factory ActionFrame({
    required ActionInfo context,
    required GlobalKey boundary,
    @Default(-1) int hash,
    @Default(true) bool dirty,
    @Default(false) bool animating,
    @Default([]) List<int> bytes,
  }) = _ActionFrame;
}

@freezed
sealed class FrameTiming with _$FrameTiming {
  const factory FrameTiming({required int capture, required int hash, required int png}) = _FrameTiming;

  const FrameTiming._();

  FrameTiming operator +(FrameTiming other) {
    return FrameTiming(capture: capture + other.capture, hash: hash + other.hash, png: png + other.png);
  }
}

@freezed
sealed class ActionInfo with _$ActionInfo {
  const factory ActionInfo({
    required String action,
    required String context,
    required String device,
    @_contextPayloadConverter required ContextPayload payload,
    required ActionType type,
    @Default({}) Map<String, Object?> settings,
    @Default(0) int state,
  }) = _ActionInfo;

  factory ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

  const ActionInfo._();

  /// Typed settings accessor with optional default.
  ///
  /// ```dart
  /// final color = action.setting<String>('color') ?? '#FFFFFF';
  /// final speed = action.setting<double>('speed', 1.0);
  /// ```
  T? setting<T>(String key, [T? defaultValue]) {
    final value = payload.settings[key];
    if (value is T) return value;
    return defaultValue;
  }
}

const ContextPayloadConverter _contextPayloadConverter = ContextPayloadConverter();

class ContextPayloadConverter implements JsonConverter<ContextPayload, Map<String, dynamic>> {
  const ContextPayloadConverter();

  @override
  sd.ContextPayload fromJson(Map<String, dynamic> json) {
    return sd.ContextPayload.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(sd.ContextPayload object) {
    return object.toJson();
  }
}

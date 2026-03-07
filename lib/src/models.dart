import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

enum ActionType {
  @JsonValue('Keypad')
  keypad,
  @JsonValue('Encoder')
  encoder,
}

@Freezed(unionKey: 'event')
sealed class ActionContext with _$ActionContext {
  const factory ActionContext.willAppear({
    required String action,
    required String context,
    required String device,
    required String event,
    required ActionPayload payload,
  }) = ActionContextWillAppear;

  const factory ActionContext.didReceiveSettings({
    String? id,
    required String action,
    required String context,
    required String device,
    required String event,
    required ActionPayload payload,
  }) = ActionContextDidReceiveSettings;

  factory ActionContext.fromJson(Map<String, dynamic> json) => _$ActionContextFromJson(json);
}

@freezed
sealed class ActionPayload with _$ActionPayload {
  const factory ActionPayload({
    @Default(ActionType.keypad) @JsonKey(name: 'controller') ActionType type,
    @Default(ActionCoordinates()) ActionCoordinates coordinates,
    @Default(false) bool isInMultiAction,
    @Default(<String, String>{}) Map<String, String> resources,
    @Default(<String, dynamic>{}) Map<String, dynamic> settings,
    int? state,
  }) = _ActionPayload;

  factory ActionPayload.fromJson(Map<String, dynamic> json) => _$ActionPayloadFromJson(json);
}

@freezed
sealed class ActionCoordinates with _$ActionCoordinates {
  const factory ActionCoordinates({@Default(0) int column, @Default(0) int row}) = _ActionCoordinates;

  factory ActionCoordinates.fromJson(Map<String, dynamic> json) => _$ActionCoordinatesFromJson(json);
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
sealed class RasterTask with _$RasterTask {
  const factory RasterTask({
    required String context,
    required GlobalKey boundary,
    @Default(-1) int hash,
    @Default(true) bool dirty,
    @Default(false) bool animating,
    @Default([]) List<int> bytes,
  }) = _RasterTask;
}

@freezed
sealed class FrameTiming with _$FrameTiming {
  const factory FrameTiming({required int capture, required int hash, required int png}) = _FrameTiming;

  const FrameTiming._();

  FrameTiming operator +(FrameTiming other) {
    return FrameTiming(capture: capture + other.capture, hash: hash + other.hash, png: png + other.png);
  }
}

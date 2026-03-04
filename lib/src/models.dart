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

  const ActionPayload._();
}

@freezed
sealed class ActionCoordinates with _$ActionCoordinates {
  const factory ActionCoordinates({@Default(0) int column, @Default(0) int row}) = _ActionCoordinates;

  factory ActionCoordinates.fromJson(Map<String, dynamic> json) => _$ActionCoordinatesFromJson(json);

  const ActionCoordinates._();
}

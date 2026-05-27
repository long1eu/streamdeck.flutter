import 'package:freezed_annotation/freezed_annotation.dart';

part 'entity.freezed.dart';
part 'entity.g.dart';

@freezed
sealed class Entity with _$Entity {
  const factory Entity({
    @JsonKey(name: 'entity_id') required String id,
    required String state,
    @Default({}) Map<String, dynamic> attributes,
  }) = _Entity;

  const Entity._();

  factory Entity.fromJson(Map<String, dynamic> json) => _$EntityFromJson(json);

  String? get unitOfMeasurement => attributes['unit_of_measurement'] as String?;

  double? get numericState => double.tryParse(state);
}

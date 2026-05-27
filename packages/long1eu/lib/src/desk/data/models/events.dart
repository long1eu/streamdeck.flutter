import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:long1eu/src/desk/data/models/entity.dart';

part 'events.freezed.dart';
part 'events.g.dart';

interface class Event {}

@freezed
sealed class StateChanged with _$StateChanged implements Event {
  const factory StateChanged({
    @JsonKey(name: 'entity_id') required String id,
    @JsonKey(name: 'new_state') required Entity state,
    @JsonKey(name: 'old_state') Entity? oldState,
  }) = _StateChanged;

  const StateChanged._();

  factory StateChanged.fromJson(Map<String, dynamic> json) =>
      _$StateChangedFromJson(json);
}

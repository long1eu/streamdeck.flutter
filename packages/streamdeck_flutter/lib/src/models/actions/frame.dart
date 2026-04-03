part of '../../../streamdeck_flutter.dart';

@freezed
sealed class ActionFrame with _$ActionFrame {
  const factory ActionFrame({
    required ActionInfo action,
    required GlobalKey boundary,
    @Default(-1) int hash,
    @Default(true) bool dirty,
    @Default(false) bool animating,
    @Default([]) List<int> bytes,
  }) = _ActionFrame;
}

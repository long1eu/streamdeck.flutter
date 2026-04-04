import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:streamdeck_client/streamdeck_client.dart';

part 'frame.freezed.dart';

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

part of '../../streamdeck_flutter.dart';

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

@freezed
sealed class FrameTiming with _$FrameTiming {
  const factory FrameTiming({required int capture, required int hash, required int png}) = _FrameTiming;

  const FrameTiming._();

  FrameTiming operator +(FrameTiming other) {
    return FrameTiming(capture: capture + other.capture, hash: hash + other.hash, png: png + other.png);
  }
}

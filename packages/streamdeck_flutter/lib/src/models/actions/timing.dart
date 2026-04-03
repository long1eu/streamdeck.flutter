part of '../../../streamdeck_flutter.dart';

@freezed
sealed class FrameTiming with _$FrameTiming {
  const factory FrameTiming({required int capture, required int hash, required int png}) = _FrameTiming;

  const FrameTiming._();

  FrameTiming operator +(FrameTiming other) {
    return FrameTiming(capture: capture + other.capture, hash: hash + other.hash, png: png + other.png);
  }
}

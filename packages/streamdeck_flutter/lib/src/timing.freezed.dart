// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FrameTiming {

  int get capture;

  int get hash;

  int get png;

  /// Create a copy of FrameTiming
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FrameTimingCopyWith<FrameTiming> get copyWith =>
      _$FrameTimingCopyWithImpl<FrameTiming>(this as FrameTiming, _$identity);


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is FrameTiming &&
        (identical(other.capture, capture) || other.capture == capture) &&
        (identical(other.hash, hash) || other.hash == hash) && (identical(other.png, png) || other.png == png));
  }


  @override
  int get hashCode => Object.hash(runtimeType, capture, hash, png);

  @override
  String toString() {
    return 'FrameTiming(capture: $capture, hash: $hash, png: $png)';
  }


}

/// @nodoc
abstract mixin class $FrameTimingCopyWith<$Res> {
  factory $FrameTimingCopyWith(FrameTiming value, $Res Function(FrameTiming) _then) = _$FrameTimingCopyWithImpl;

  @useResult
  $Res call({
    int capture, int hash, int png
  });


}

/// @nodoc
class _$FrameTimingCopyWithImpl<$Res>
    implements $FrameTimingCopyWith<$Res> {
  _$FrameTimingCopyWithImpl(this._self, this._then);

  final FrameTiming _self;
  final $Res Function(FrameTiming) _then;

  /// Create a copy of FrameTiming
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? capture = null, Object? hash = null, Object? png = null,}) {
    return _then(_self.copyWith(
      capture: null == capture ? _self.capture : capture // ignore: cast_nullable_to_non_nullable
      as int, hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
    as int, png: null == png ? _self.png : png // ignore: cast_nullable_to_non_nullable
    as int,
    ));
  }

}


/// Adds pattern-matching-related methods to [FrameTiming].
extension FrameTimingPatterns on FrameTiming {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _FrameTiming value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _FrameTiming() when $default != null:
  return $default(_that);case _:
  return orElse();

  }
  }
  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrameTiming value) $default,){
  final _that = this;
  switch (_that) {
  case _FrameTiming():
  return $default(_that);}
  }
  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrameTiming value)? $default,){
  final _that = this;
  switch (_that) {
  case _FrameTiming() when $default != null:
  return $default(_that);case _:
  return null;

  }
  }
  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int capture, int hash, int png)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _FrameTiming() when $default != null:
  return $default(_that.capture,_that.hash,_that.png);case _:
  return orElse();

  }
  }
  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int capture, int hash, int png) $default,) {final _that = this;
  switch (_that) {
  case _FrameTiming():
  return $default(_that.capture,_that.hash,_that.png);}
  }
  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int capture, int hash, int png)? $default,) {final _that = this;
  switch (_that) {
  case _FrameTiming() when $default != null:
  return $default(_that.capture,_that.hash,_that.png);case _:
  return null;

  }
  }

}

/// @nodoc


class _FrameTiming extends FrameTiming {
  const _FrameTiming({required this.capture, required this.hash, required this.png}) : super._();


  @override final int capture;
  @override final int hash;
  @override final int png;

  /// Create a copy of FrameTiming
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FrameTimingCopyWith<_FrameTiming> get copyWith => __$FrameTimingCopyWithImpl<_FrameTiming>(this, _$identity);


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _FrameTiming &&
        (identical(other.capture, capture) || other.capture == capture) &&
        (identical(other.hash, hash) || other.hash == hash) && (identical(other.png, png) || other.png == png));
  }


  @override
  int get hashCode => Object.hash(runtimeType, capture, hash, png);

  @override
  String toString() {
    return 'FrameTiming(capture: $capture, hash: $hash, png: $png)';
  }


}

/// @nodoc
abstract mixin class _$FrameTimingCopyWith<$Res> implements $FrameTimingCopyWith<$Res> {
  factory _$FrameTimingCopyWith(_FrameTiming value, $Res Function(_FrameTiming) _then) = __$FrameTimingCopyWithImpl;

  @override
  @useResult
  $Res call({
    int capture, int hash, int png
  });


}

/// @nodoc
class __$FrameTimingCopyWithImpl<$Res>
    implements _$FrameTimingCopyWith<$Res> {
  __$FrameTimingCopyWithImpl(this._self, this._then);

  final _FrameTiming _self;
  final $Res Function(_FrameTiming) _then;

  /// Create a copy of FrameTiming
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? capture = null, Object? hash = null, Object? png = null,}) {
    return _then(_FrameTiming(
      capture: null == capture ? _self.capture : capture // ignore: cast_nullable_to_non_nullable
      as int, hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
    as int, png: null == png ? _self.png : png // ignore: cast_nullable_to_non_nullable
    as int,
    ));
  }


}

// dart format on

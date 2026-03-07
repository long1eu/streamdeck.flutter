// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'raster_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RasterTask implements DiagnosticableTreeMixin {

 String get context; GlobalKey get boundry; bool get dirty; bool get animating;
/// Create a copy of RasterTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RasterTaskCopyWith<RasterTask> get copyWith => _$RasterTaskCopyWithImpl<RasterTask>(this as RasterTask, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'RasterTask'))
    ..add(DiagnosticsProperty('context', context))..add(DiagnosticsProperty('boundry', boundry))..add(DiagnosticsProperty('dirty', dirty))..add(DiagnosticsProperty('animating', animating));
}



@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'RasterTask(context: $context, boundry: $boundry, dirty: $dirty, animating: $animating)';
}


}

/// @nodoc
abstract mixin class $RasterTaskCopyWith<$Res>  {
  factory $RasterTaskCopyWith(RasterTask value, $Res Function(RasterTask) _then) = _$RasterTaskCopyWithImpl;
@useResult
$Res call({
 String context, GlobalKey boundry, bool dirty, bool animating
});




}
/// @nodoc
class _$RasterTaskCopyWithImpl<$Res>
    implements $RasterTaskCopyWith<$Res> {
  _$RasterTaskCopyWithImpl(this._self, this._then);

  final RasterTask _self;
  final $Res Function(RasterTask) _then;

/// Create a copy of RasterTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? context = null,Object? boundry = null,Object? dirty = null,Object? animating = null,}) {
  return _then(_self.copyWith(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,boundry: null == boundry ? _self.boundry : boundry // ignore: cast_nullable_to_non_nullable
as GlobalKey,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RasterTask].
extension RasterTaskPatterns on RasterTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RasterTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RasterTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RasterTask value)  $default,){
final _that = this;
switch (_that) {
case _RasterTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RasterTask value)?  $default,){
final _that = this;
switch (_that) {
case _RasterTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String context,  GlobalKey boundry,  bool dirty,  bool animating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RasterTask() when $default != null:
return $default(_that.context,_that.boundry,_that.dirty,_that.animating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String context,  GlobalKey boundry,  bool dirty,  bool animating)  $default,) {final _that = this;
switch (_that) {
case _RasterTask():
return $default(_that.context,_that.boundry,_that.dirty,_that.animating);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String context,  GlobalKey boundry,  bool dirty,  bool animating)?  $default,) {final _that = this;
switch (_that) {
case _RasterTask() when $default != null:
return $default(_that.context,_that.boundry,_that.dirty,_that.animating);case _:
  return null;

}
}

}

/// @nodoc


class _RasterTask with DiagnosticableTreeMixin implements RasterTask {
  const _RasterTask({required this.context, required this.boundry, this.dirty = false, this.animating = false});
  

@override final  String context;
@override final  GlobalKey boundry;
@override@JsonKey() final  bool dirty;
@override@JsonKey() final  bool animating;

/// Create a copy of RasterTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RasterTaskCopyWith<_RasterTask> get copyWith => __$RasterTaskCopyWithImpl<_RasterTask>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'RasterTask'))
    ..add(DiagnosticsProperty('context', context))..add(DiagnosticsProperty('boundry', boundry))..add(DiagnosticsProperty('dirty', dirty))..add(DiagnosticsProperty('animating', animating));
}



@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'RasterTask(context: $context, boundry: $boundry, dirty: $dirty, animating: $animating)';
}


}

/// @nodoc
abstract mixin class _$RasterTaskCopyWith<$Res> implements $RasterTaskCopyWith<$Res> {
  factory _$RasterTaskCopyWith(_RasterTask value, $Res Function(_RasterTask) _then) = __$RasterTaskCopyWithImpl;
@override @useResult
$Res call({
 String context, GlobalKey boundry, bool dirty, bool animating
});




}
/// @nodoc
class __$RasterTaskCopyWithImpl<$Res>
    implements _$RasterTaskCopyWith<$Res> {
  __$RasterTaskCopyWithImpl(this._self, this._then);

  final _RasterTask _self;
  final $Res Function(_RasterTask) _then;

/// Create a copy of RasterTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? context = null,Object? boundry = null,Object? dirty = null,Object? animating = null,}) {
  return _then(_RasterTask(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,boundry: null == boundry ? _self.boundry : boundry // ignore: cast_nullable_to_non_nullable
as GlobalKey,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'frame.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RenderTask implements DiagnosticableTreeMixin {

 ActionInfo get action; GlobalKey get boundary; int get hash; bool get dirty; bool get animating; List<int> get bytes;
/// Create a copy of RenderTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RenderTaskCopyWith<RenderTask> get copyWith => _$RenderTaskCopyWithImpl<RenderTask>(this as RenderTask, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'RenderTask'))
    ..add(DiagnosticsProperty('action', action))..add(DiagnosticsProperty('boundary', boundary))..add(DiagnosticsProperty('hash', hash))..add(DiagnosticsProperty('dirty', dirty))..add(DiagnosticsProperty('animating', animating))..add(DiagnosticsProperty('bytes', bytes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RenderTask&&(identical(other.action, action) || other.action == action)&&(identical(other.boundary, boundary) || other.boundary == boundary)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.animating, animating) || other.animating == animating)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,action,boundary,hash,dirty,animating,const DeepCollectionEquality().hash(bytes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'RenderTask(action: $action, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $RenderTaskCopyWith<$Res>  {
  factory $RenderTaskCopyWith(RenderTask value, $Res Function(RenderTask) _then) = _$RenderTaskCopyWithImpl;
@useResult
$Res call({
 ActionInfo action, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
});


$ActionInfoCopyWith<$Res> get action;

}
/// @nodoc
class _$RenderTaskCopyWithImpl<$Res>
    implements $RenderTaskCopyWith<$Res> {
  _$RenderTaskCopyWithImpl(this._self, this._then);

  final RenderTask _self;
  final $Res Function(RenderTask) _then;

/// Create a copy of RenderTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_self.copyWith(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ActionInfo,boundary: null == boundary ? _self.boundary : boundary // ignore: cast_nullable_to_non_nullable
as GlobalKey,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}
/// Create a copy of RenderTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionInfoCopyWith<$Res> get action {
  
  return $ActionInfoCopyWith<$Res>(_self.action, (value) {
    return _then(_self.copyWith(action: value));
  });
}
}


/// Adds pattern-matching-related methods to [RenderTask].
extension RenderTaskPatterns on RenderTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RenderTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RenderTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RenderTask value)  $default,){
final _that = this;
switch (_that) {
case _RenderTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RenderTask value)?  $default,){
final _that = this;
switch (_that) {
case _RenderTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ActionInfo action,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RenderTask() when $default != null:
return $default(_that.action,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ActionInfo action,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)  $default,) {final _that = this;
switch (_that) {
case _RenderTask():
return $default(_that.action,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ActionInfo action,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)?  $default,) {final _that = this;
switch (_that) {
case _RenderTask() when $default != null:
return $default(_that.action,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _RenderTask with DiagnosticableTreeMixin implements RenderTask {
  const _RenderTask({required this.action, required this.boundary, this.hash = -1, this.dirty = true, this.animating = false, final  List<int> bytes = const []}): _bytes = bytes;
  

@override final  ActionInfo action;
@override final  GlobalKey boundary;
@override@JsonKey() final  int hash;
@override@JsonKey() final  bool dirty;
@override@JsonKey() final  bool animating;
 final  List<int> _bytes;
@override@JsonKey() List<int> get bytes {
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bytes);
}


/// Create a copy of RenderTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RenderTaskCopyWith<_RenderTask> get copyWith => __$RenderTaskCopyWithImpl<_RenderTask>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'RenderTask'))
    ..add(DiagnosticsProperty('action', action))..add(DiagnosticsProperty('boundary', boundary))..add(DiagnosticsProperty('hash', hash))..add(DiagnosticsProperty('dirty', dirty))..add(DiagnosticsProperty('animating', animating))..add(DiagnosticsProperty('bytes', bytes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RenderTask&&(identical(other.action, action) || other.action == action)&&(identical(other.boundary, boundary) || other.boundary == boundary)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.animating, animating) || other.animating == animating)&&const DeepCollectionEquality().equals(other._bytes, _bytes));
}


@override
int get hashCode => Object.hash(runtimeType,action,boundary,hash,dirty,animating,const DeepCollectionEquality().hash(_bytes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'RenderTask(action: $action, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$RenderTaskCopyWith<$Res> implements $RenderTaskCopyWith<$Res> {
  factory _$RenderTaskCopyWith(_RenderTask value, $Res Function(_RenderTask) _then) = __$RenderTaskCopyWithImpl;
@override @useResult
$Res call({
 ActionInfo action, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
});


@override $ActionInfoCopyWith<$Res> get action;

}
/// @nodoc
class __$RenderTaskCopyWithImpl<$Res>
    implements _$RenderTaskCopyWith<$Res> {
  __$RenderTaskCopyWithImpl(this._self, this._then);

  final _RenderTask _self;
  final $Res Function(_RenderTask) _then;

/// Create a copy of RenderTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_RenderTask(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ActionInfo,boundary: null == boundary ? _self.boundary : boundary // ignore: cast_nullable_to_non_nullable
as GlobalKey,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,bytes: null == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

/// Create a copy of RenderTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionInfoCopyWith<$Res> get action {
  
  return $ActionInfoCopyWith<$Res>(_self.action, (value) {
    return _then(_self.copyWith(action: value));
  });
}
}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'streamdeck_flutter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionFrame implements DiagnosticableTreeMixin {

 ActionInfo get action; GlobalKey get boundary; int get hash; bool get dirty; bool get animating; List<int> get bytes;
/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionFrameCopyWith<ActionFrame> get copyWith => _$ActionFrameCopyWithImpl<ActionFrame>(this as ActionFrame, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ActionFrame'))
    ..add(DiagnosticsProperty('action', action))..add(DiagnosticsProperty('boundary', boundary))..add(DiagnosticsProperty('hash', hash))..add(DiagnosticsProperty('dirty', dirty))..add(DiagnosticsProperty('animating', animating))..add(DiagnosticsProperty('bytes', bytes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionFrame&&(identical(other.action, action) || other.action == action)&&(identical(other.boundary, boundary) || other.boundary == boundary)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.animating, animating) || other.animating == animating)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,action,boundary,hash,dirty,animating,const DeepCollectionEquality().hash(bytes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ActionFrame(action: $action, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $ActionFrameCopyWith<$Res>  {
  factory $ActionFrameCopyWith(ActionFrame value, $Res Function(ActionFrame) _then) = _$ActionFrameCopyWithImpl;
@useResult
$Res call({
 ActionInfo action, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
});


$ActionInfoCopyWith<$Res> get action;

}
/// @nodoc
class _$ActionFrameCopyWithImpl<$Res>
    implements $ActionFrameCopyWith<$Res> {
  _$ActionFrameCopyWithImpl(this._self, this._then);

  final ActionFrame _self;
  final $Res Function(ActionFrame) _then;

/// Create a copy of ActionFrame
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
/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionInfoCopyWith<$Res> get action {
  
  return $ActionInfoCopyWith<$Res>(_self.action, (value) {
    return _then(_self.copyWith(action: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionFrame].
extension ActionFramePatterns on ActionFrame {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionFrame value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionFrame() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionFrame value)  $default,){
final _that = this;
switch (_that) {
case _ActionFrame():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionFrame value)?  $default,){
final _that = this;
switch (_that) {
case _ActionFrame() when $default != null:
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
case _ActionFrame() when $default != null:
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
case _ActionFrame():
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
case _ActionFrame() when $default != null:
return $default(_that.action,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _ActionFrame with DiagnosticableTreeMixin implements ActionFrame {
  const _ActionFrame({required this.action, required this.boundary, this.hash = -1, this.dirty = true, this.animating = false, final  List<int> bytes = const []}): _bytes = bytes;
  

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


/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionFrameCopyWith<_ActionFrame> get copyWith => __$ActionFrameCopyWithImpl<_ActionFrame>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ActionFrame'))
    ..add(DiagnosticsProperty('action', action))..add(DiagnosticsProperty('boundary', boundary))..add(DiagnosticsProperty('hash', hash))..add(DiagnosticsProperty('dirty', dirty))..add(DiagnosticsProperty('animating', animating))..add(DiagnosticsProperty('bytes', bytes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionFrame&&(identical(other.action, action) || other.action == action)&&(identical(other.boundary, boundary) || other.boundary == boundary)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.animating, animating) || other.animating == animating)&&const DeepCollectionEquality().equals(other._bytes, _bytes));
}


@override
int get hashCode => Object.hash(runtimeType,action,boundary,hash,dirty,animating,const DeepCollectionEquality().hash(_bytes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ActionFrame(action: $action, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$ActionFrameCopyWith<$Res> implements $ActionFrameCopyWith<$Res> {
  factory _$ActionFrameCopyWith(_ActionFrame value, $Res Function(_ActionFrame) _then) = __$ActionFrameCopyWithImpl;
@override @useResult
$Res call({
 ActionInfo action, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
});


@override $ActionInfoCopyWith<$Res> get action;

}
/// @nodoc
class __$ActionFrameCopyWithImpl<$Res>
    implements _$ActionFrameCopyWith<$Res> {
  __$ActionFrameCopyWithImpl(this._self, this._then);

  final _ActionFrame _self;
  final $Res Function(_ActionFrame) _then;

/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_ActionFrame(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ActionInfo,boundary: null == boundary ? _self.boundary : boundary // ignore: cast_nullable_to_non_nullable
as GlobalKey,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,bytes: null == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionInfoCopyWith<$Res> get action {
  
  return $ActionInfoCopyWith<$Res>(_self.action, (value) {
    return _then(_self.copyWith(action: value));
  });
}
}

/// @nodoc
mixin _$FrameTiming implements DiagnosticableTreeMixin {

 int get capture; int get hash; int get png;
/// Create a copy of FrameTiming
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrameTimingCopyWith<FrameTiming> get copyWith => _$FrameTimingCopyWithImpl<FrameTiming>(this as FrameTiming, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'FrameTiming'))
    ..add(DiagnosticsProperty('capture', capture))..add(DiagnosticsProperty('hash', hash))..add(DiagnosticsProperty('png', png));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrameTiming&&(identical(other.capture, capture) || other.capture == capture)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.png, png) || other.png == png));
}


@override
int get hashCode => Object.hash(runtimeType,capture,hash,png);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'FrameTiming(capture: $capture, hash: $hash, png: $png)';
}


}

/// @nodoc
abstract mixin class $FrameTimingCopyWith<$Res>  {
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
@pragma('vm:prefer-inline') @override $Res call({Object? capture = null,Object? hash = null,Object? png = null,}) {
  return _then(_self.copyWith(
capture: null == capture ? _self.capture : capture // ignore: cast_nullable_to_non_nullable
as int,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,png: null == png ? _self.png : png // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FrameTiming value)?  $default,{required TResult orElse(),}){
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrameTiming value)  $default,){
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrameTiming value)?  $default,){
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int capture,  int hash,  int png)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int capture,  int hash,  int png)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int capture,  int hash,  int png)?  $default,) {final _that = this;
switch (_that) {
case _FrameTiming() when $default != null:
return $default(_that.capture,_that.hash,_that.png);case _:
  return null;

}
}

}

/// @nodoc


class _FrameTiming extends FrameTiming with DiagnosticableTreeMixin {
  const _FrameTiming({required this.capture, required this.hash, required this.png}): super._();
  

@override final  int capture;
@override final  int hash;
@override final  int png;

/// Create a copy of FrameTiming
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrameTimingCopyWith<_FrameTiming> get copyWith => __$FrameTimingCopyWithImpl<_FrameTiming>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'FrameTiming'))
    ..add(DiagnosticsProperty('capture', capture))..add(DiagnosticsProperty('hash', hash))..add(DiagnosticsProperty('png', png));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrameTiming&&(identical(other.capture, capture) || other.capture == capture)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.png, png) || other.png == png));
}


@override
int get hashCode => Object.hash(runtimeType,capture,hash,png);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'FrameTiming(capture: $capture, hash: $hash, png: $png)';
}


}

/// @nodoc
abstract mixin class _$FrameTimingCopyWith<$Res> implements $FrameTimingCopyWith<$Res> {
  factory _$FrameTimingCopyWith(_FrameTiming value, $Res Function(_FrameTiming) _then) = __$FrameTimingCopyWithImpl;
@override @useResult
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
@override @pragma('vm:prefer-inline') $Res call({Object? capture = null,Object? hash = null,Object? png = null,}) {
  return _then(_FrameTiming(
capture: null == capture ? _self.capture : capture // ignore: cast_nullable_to_non_nullable
as int,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,png: null == png ? _self.png : png // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

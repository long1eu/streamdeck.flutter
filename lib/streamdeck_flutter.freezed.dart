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


/// @nodoc
mixin _$ActionInfo implements DiagnosticableTreeMixin {

 String get action; String get context; String get device;@_contextPayloadConverter ContextPayload get payload; ActionType get type; Map<String, Object?> get settings; int get state;
/// Create a copy of ActionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionInfoCopyWith<ActionInfo> get copyWith => _$ActionInfoCopyWithImpl<ActionInfo>(this as ActionInfo, _$identity);

  /// Serializes this ActionInfo to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ActionInfo'))
    ..add(DiagnosticsProperty('action', action))..add(DiagnosticsProperty('context', context))..add(DiagnosticsProperty('device', device))..add(DiagnosticsProperty('payload', payload))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('settings', settings))..add(DiagnosticsProperty('state', state));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionInfo&&(identical(other.action, action) || other.action == action)&&(identical(other.context, context) || other.context == context)&&(identical(other.device, device) || other.device == device)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.settings, settings)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,context,device,payload,type,const DeepCollectionEquality().hash(settings),state);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ActionInfo(action: $action, context: $context, device: $device, payload: $payload, type: $type, settings: $settings, state: $state)';
}


}

/// @nodoc
abstract mixin class $ActionInfoCopyWith<$Res>  {
  factory $ActionInfoCopyWith(ActionInfo value, $Res Function(ActionInfo) _then) = _$ActionInfoCopyWithImpl;
@useResult
$Res call({
 String action, String context, String device,@_contextPayloadConverter ContextPayload payload, ActionType type, Map<String, Object?> settings, int state
});




}
/// @nodoc
class _$ActionInfoCopyWithImpl<$Res>
    implements $ActionInfoCopyWith<$Res> {
  _$ActionInfoCopyWithImpl(this._self, this._then);

  final ActionInfo _self;
  final $Res Function(ActionInfo) _then;

/// Create a copy of ActionInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? context = null,Object? device = null,Object? payload = null,Object? type = null,Object? settings = null,Object? state = null,}) {
  return _then(_self.copyWith(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ContextPayload,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ActionType,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionInfo].
extension ActionInfoPatterns on ActionInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionInfo value)  $default,){
final _that = this;
switch (_that) {
case _ActionInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ActionInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action,  String context,  String device, @_contextPayloadConverter  ContextPayload payload,  ActionType type,  Map<String, Object?> settings,  int state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionInfo() when $default != null:
return $default(_that.action,_that.context,_that.device,_that.payload,_that.type,_that.settings,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action,  String context,  String device, @_contextPayloadConverter  ContextPayload payload,  ActionType type,  Map<String, Object?> settings,  int state)  $default,) {final _that = this;
switch (_that) {
case _ActionInfo():
return $default(_that.action,_that.context,_that.device,_that.payload,_that.type,_that.settings,_that.state);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action,  String context,  String device, @_contextPayloadConverter  ContextPayload payload,  ActionType type,  Map<String, Object?> settings,  int state)?  $default,) {final _that = this;
switch (_that) {
case _ActionInfo() when $default != null:
return $default(_that.action,_that.context,_that.device,_that.payload,_that.type,_that.settings,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionInfo extends ActionInfo with DiagnosticableTreeMixin {
  const _ActionInfo({required this.action, required this.context, required this.device, @_contextPayloadConverter required this.payload, required this.type, final  Map<String, Object?> settings = const {}, this.state = 0}): _settings = settings,super._();
  factory _ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

@override final  String action;
@override final  String context;
@override final  String device;
@override@_contextPayloadConverter final  ContextPayload payload;
@override final  ActionType type;
 final  Map<String, Object?> _settings;
@override@JsonKey() Map<String, Object?> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}

@override@JsonKey() final  int state;

/// Create a copy of ActionInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionInfoCopyWith<_ActionInfo> get copyWith => __$ActionInfoCopyWithImpl<_ActionInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionInfoToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ActionInfo'))
    ..add(DiagnosticsProperty('action', action))..add(DiagnosticsProperty('context', context))..add(DiagnosticsProperty('device', device))..add(DiagnosticsProperty('payload', payload))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('settings', settings))..add(DiagnosticsProperty('state', state));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionInfo&&(identical(other.action, action) || other.action == action)&&(identical(other.context, context) || other.context == context)&&(identical(other.device, device) || other.device == device)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._settings, _settings)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,context,device,payload,type,const DeepCollectionEquality().hash(_settings),state);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ActionInfo(action: $action, context: $context, device: $device, payload: $payload, type: $type, settings: $settings, state: $state)';
}


}

/// @nodoc
abstract mixin class _$ActionInfoCopyWith<$Res> implements $ActionInfoCopyWith<$Res> {
  factory _$ActionInfoCopyWith(_ActionInfo value, $Res Function(_ActionInfo) _then) = __$ActionInfoCopyWithImpl;
@override @useResult
$Res call({
 String action, String context, String device,@_contextPayloadConverter ContextPayload payload, ActionType type, Map<String, Object?> settings, int state
});




}
/// @nodoc
class __$ActionInfoCopyWithImpl<$Res>
    implements _$ActionInfoCopyWith<$Res> {
  __$ActionInfoCopyWithImpl(this._self, this._then);

  final _ActionInfo _self;
  final $Res Function(_ActionInfo) _then;

/// Create a copy of ActionInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? context = null,Object? device = null,Object? payload = null,Object? type = null,Object? settings = null,Object? state = null,}) {
  return _then(_ActionInfo(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ContextPayload,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ActionType,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DeviceConnection implements DiagnosticableTreeMixin {

 int get port; String get uuid; String get registerEvent; DeviceInfo get info;
/// Create a copy of DeviceConnection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceConnectionCopyWith<DeviceConnection> get copyWith => _$DeviceConnectionCopyWithImpl<DeviceConnection>(this as DeviceConnection, _$identity);

  /// Serializes this DeviceConnection to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceConnection'))
    ..add(DiagnosticsProperty('port', port))..add(DiagnosticsProperty('uuid', uuid))..add(DiagnosticsProperty('registerEvent', registerEvent))..add(DiagnosticsProperty('info', info));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceConnection&&(identical(other.port, port) || other.port == port)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,port,uuid,registerEvent,info);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceConnection(port: $port, uuid: $uuid, registerEvent: $registerEvent, info: $info)';
}


}

/// @nodoc
abstract mixin class $DeviceConnectionCopyWith<$Res>  {
  factory $DeviceConnectionCopyWith(DeviceConnection value, $Res Function(DeviceConnection) _then) = _$DeviceConnectionCopyWithImpl;
@useResult
$Res call({
 int port, String uuid, String registerEvent, DeviceInfo info
});


$DeviceInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$DeviceConnectionCopyWithImpl<$Res>
    implements $DeviceConnectionCopyWith<$Res> {
  _$DeviceConnectionCopyWithImpl(this._self, this._then);

  final DeviceConnection _self;
  final $Res Function(DeviceConnection) _then;

/// Create a copy of DeviceConnection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? port = null,Object? uuid = null,Object? registerEvent = null,Object? info = null,}) {
  return _then(_self.copyWith(
port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,registerEvent: null == registerEvent ? _self.registerEvent : registerEvent // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as DeviceInfo,
  ));
}
/// Create a copy of DeviceConnection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<$Res> get info {
  
  return $DeviceInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeviceConnection].
extension DeviceConnectionPatterns on DeviceConnection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceConnection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceConnection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceConnection value)  $default,){
final _that = this;
switch (_that) {
case _DeviceConnection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceConnection value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceConnection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int port,  String uuid,  String registerEvent,  DeviceInfo info)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceConnection() when $default != null:
return $default(_that.port,_that.uuid,_that.registerEvent,_that.info);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int port,  String uuid,  String registerEvent,  DeviceInfo info)  $default,) {final _that = this;
switch (_that) {
case _DeviceConnection():
return $default(_that.port,_that.uuid,_that.registerEvent,_that.info);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int port,  String uuid,  String registerEvent,  DeviceInfo info)?  $default,) {final _that = this;
switch (_that) {
case _DeviceConnection() when $default != null:
return $default(_that.port,_that.uuid,_that.registerEvent,_that.info);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceConnection with DiagnosticableTreeMixin implements DeviceConnection {
  const _DeviceConnection({required this.port, required this.uuid, required this.registerEvent, required this.info});
  factory _DeviceConnection.fromJson(Map<String, dynamic> json) => _$DeviceConnectionFromJson(json);

@override final  int port;
@override final  String uuid;
@override final  String registerEvent;
@override final  DeviceInfo info;

/// Create a copy of DeviceConnection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceConnectionCopyWith<_DeviceConnection> get copyWith => __$DeviceConnectionCopyWithImpl<_DeviceConnection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceConnectionToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceConnection'))
    ..add(DiagnosticsProperty('port', port))..add(DiagnosticsProperty('uuid', uuid))..add(DiagnosticsProperty('registerEvent', registerEvent))..add(DiagnosticsProperty('info', info));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceConnection&&(identical(other.port, port) || other.port == port)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,port,uuid,registerEvent,info);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceConnection(port: $port, uuid: $uuid, registerEvent: $registerEvent, info: $info)';
}


}

/// @nodoc
abstract mixin class _$DeviceConnectionCopyWith<$Res> implements $DeviceConnectionCopyWith<$Res> {
  factory _$DeviceConnectionCopyWith(_DeviceConnection value, $Res Function(_DeviceConnection) _then) = __$DeviceConnectionCopyWithImpl;
@override @useResult
$Res call({
 int port, String uuid, String registerEvent, DeviceInfo info
});


@override $DeviceInfoCopyWith<$Res> get info;

}
/// @nodoc
class __$DeviceConnectionCopyWithImpl<$Res>
    implements _$DeviceConnectionCopyWith<$Res> {
  __$DeviceConnectionCopyWithImpl(this._self, this._then);

  final _DeviceConnection _self;
  final $Res Function(_DeviceConnection) _then;

/// Create a copy of DeviceConnection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? port = null,Object? uuid = null,Object? registerEvent = null,Object? info = null,}) {
  return _then(_DeviceConnection(
port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,registerEvent: null == registerEvent ? _self.registerEvent : registerEvent // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as DeviceInfo,
  ));
}

/// Create a copy of DeviceConnection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<$Res> get info {
  
  return $DeviceInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// @nodoc
mixin _$PluginManifest implements DiagnosticableTreeMixin {

@JsonKey(name: 'UUID') String get uuid;@JsonKey(name: 'Name') String get name;@JsonKey(name: 'Description') String get description;@JsonKey(name: 'Icon') String get icon;@JsonKey(name: 'Version') String get version;@JsonKey(name: 'SDKVersion') int get sdkVersion;@JsonKey(name: 'CodePath') String get codePath;@JsonKey(name: 'Actions') List<ManifestAction> get actions;@JsonKey(name: 'OS') List<ManifestOS> get os;@JsonKey(name: 'Software') ManifestSoftware get software;@JsonKey(name: 'Author') String? get author;@JsonKey(name: 'CodePathMac') String? get codePathMac;@JsonKey(name: 'CodePathWin') String? get codePathWin;@JsonKey(name: 'Category') String? get category;@JsonKey(name: 'CategoryIcon') String? get categoryIcon;@JsonKey(name: 'PropertyInspectorPath') String? get propertyInspectorPath;@JsonKey(name: 'DefaultWindowSize') List<int>? get defaultWindowSize;@JsonKey(name: 'URL') String? get url;@JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? get applicationsToMonitor;@JsonKey(name: 'Profiles') List<ManifestProfile>? get profiles;
/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PluginManifestCopyWith<PluginManifest> get copyWith => _$PluginManifestCopyWithImpl<PluginManifest>(this as PluginManifest, _$identity);

  /// Serializes this PluginManifest to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PluginManifest'))
    ..add(DiagnosticsProperty('uuid', uuid))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('icon', icon))..add(DiagnosticsProperty('version', version))..add(DiagnosticsProperty('sdkVersion', sdkVersion))..add(DiagnosticsProperty('codePath', codePath))..add(DiagnosticsProperty('actions', actions))..add(DiagnosticsProperty('os', os))..add(DiagnosticsProperty('software', software))..add(DiagnosticsProperty('author', author))..add(DiagnosticsProperty('codePathMac', codePathMac))..add(DiagnosticsProperty('codePathWin', codePathWin))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('categoryIcon', categoryIcon))..add(DiagnosticsProperty('propertyInspectorPath', propertyInspectorPath))..add(DiagnosticsProperty('defaultWindowSize', defaultWindowSize))..add(DiagnosticsProperty('url', url))..add(DiagnosticsProperty('applicationsToMonitor', applicationsToMonitor))..add(DiagnosticsProperty('profiles', profiles));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PluginManifest&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.version, version) || other.version == version)&&(identical(other.sdkVersion, sdkVersion) || other.sdkVersion == sdkVersion)&&(identical(other.codePath, codePath) || other.codePath == codePath)&&const DeepCollectionEquality().equals(other.actions, actions)&&const DeepCollectionEquality().equals(other.os, os)&&(identical(other.software, software) || other.software == software)&&(identical(other.author, author) || other.author == author)&&(identical(other.codePathMac, codePathMac) || other.codePathMac == codePathMac)&&(identical(other.codePathWin, codePathWin) || other.codePathWin == codePathWin)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.propertyInspectorPath, propertyInspectorPath) || other.propertyInspectorPath == propertyInspectorPath)&&const DeepCollectionEquality().equals(other.defaultWindowSize, defaultWindowSize)&&(identical(other.url, url) || other.url == url)&&(identical(other.applicationsToMonitor, applicationsToMonitor) || other.applicationsToMonitor == applicationsToMonitor)&&const DeepCollectionEquality().equals(other.profiles, profiles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,uuid,name,description,icon,version,sdkVersion,codePath,const DeepCollectionEquality().hash(actions),const DeepCollectionEquality().hash(os),software,author,codePathMac,codePathWin,category,categoryIcon,propertyInspectorPath,const DeepCollectionEquality().hash(defaultWindowSize),url,applicationsToMonitor,const DeepCollectionEquality().hash(profiles)]);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PluginManifest(uuid: $uuid, name: $name, description: $description, icon: $icon, version: $version, sdkVersion: $sdkVersion, codePath: $codePath, actions: $actions, os: $os, software: $software, author: $author, codePathMac: $codePathMac, codePathWin: $codePathWin, category: $category, categoryIcon: $categoryIcon, propertyInspectorPath: $propertyInspectorPath, defaultWindowSize: $defaultWindowSize, url: $url, applicationsToMonitor: $applicationsToMonitor, profiles: $profiles)';
}


}

/// @nodoc
abstract mixin class $PluginManifestCopyWith<$Res>  {
  factory $PluginManifestCopyWith(PluginManifest value, $Res Function(PluginManifest) _then) = _$PluginManifestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'UUID') String uuid,@JsonKey(name: 'Name') String name,@JsonKey(name: 'Description') String description,@JsonKey(name: 'Icon') String icon,@JsonKey(name: 'Version') String version,@JsonKey(name: 'SDKVersion') int sdkVersion,@JsonKey(name: 'CodePath') String codePath,@JsonKey(name: 'Actions') List<ManifestAction> actions,@JsonKey(name: 'OS') List<ManifestOS> os,@JsonKey(name: 'Software') ManifestSoftware software,@JsonKey(name: 'Author') String? author,@JsonKey(name: 'CodePathMac') String? codePathMac,@JsonKey(name: 'CodePathWin') String? codePathWin,@JsonKey(name: 'Category') String? category,@JsonKey(name: 'CategoryIcon') String? categoryIcon,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'DefaultWindowSize') List<int>? defaultWindowSize,@JsonKey(name: 'URL') String? url,@JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? applicationsToMonitor,@JsonKey(name: 'Profiles') List<ManifestProfile>? profiles
});


$ManifestSoftwareCopyWith<$Res> get software;$ManifestApplicationsToMonitorCopyWith<$Res>? get applicationsToMonitor;

}
/// @nodoc
class _$PluginManifestCopyWithImpl<$Res>
    implements $PluginManifestCopyWith<$Res> {
  _$PluginManifestCopyWithImpl(this._self, this._then);

  final PluginManifest _self;
  final $Res Function(PluginManifest) _then;

/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? name = null,Object? description = null,Object? icon = null,Object? version = null,Object? sdkVersion = null,Object? codePath = null,Object? actions = null,Object? os = null,Object? software = null,Object? author = freezed,Object? codePathMac = freezed,Object? codePathWin = freezed,Object? category = freezed,Object? categoryIcon = freezed,Object? propertyInspectorPath = freezed,Object? defaultWindowSize = freezed,Object? url = freezed,Object? applicationsToMonitor = freezed,Object? profiles = freezed,}) {
  return _then(_self.copyWith(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,sdkVersion: null == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as int,codePath: null == codePath ? _self.codePath : codePath // ignore: cast_nullable_to_non_nullable
as String,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<ManifestAction>,os: null == os ? _self.os : os // ignore: cast_nullable_to_non_nullable
as List<ManifestOS>,software: null == software ? _self.software : software // ignore: cast_nullable_to_non_nullable
as ManifestSoftware,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,codePathMac: freezed == codePathMac ? _self.codePathMac : codePathMac // ignore: cast_nullable_to_non_nullable
as String?,codePathWin: freezed == codePathWin ? _self.codePathWin : codePathWin // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,defaultWindowSize: freezed == defaultWindowSize ? _self.defaultWindowSize : defaultWindowSize // ignore: cast_nullable_to_non_nullable
as List<int>?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,applicationsToMonitor: freezed == applicationsToMonitor ? _self.applicationsToMonitor : applicationsToMonitor // ignore: cast_nullable_to_non_nullable
as ManifestApplicationsToMonitor?,profiles: freezed == profiles ? _self.profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<ManifestProfile>?,
  ));
}
/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestSoftwareCopyWith<$Res> get software {
  
  return $ManifestSoftwareCopyWith<$Res>(_self.software, (value) {
    return _then(_self.copyWith(software: value));
  });
}/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestApplicationsToMonitorCopyWith<$Res>? get applicationsToMonitor {
    if (_self.applicationsToMonitor == null) {
    return null;
  }

  return $ManifestApplicationsToMonitorCopyWith<$Res>(_self.applicationsToMonitor!, (value) {
    return _then(_self.copyWith(applicationsToMonitor: value));
  });
}
}


/// Adds pattern-matching-related methods to [PluginManifest].
extension PluginManifestPatterns on PluginManifest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PluginManifest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PluginManifest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PluginManifest value)  $default,){
final _that = this;
switch (_that) {
case _PluginManifest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PluginManifest value)?  $default,){
final _that = this;
switch (_that) {
case _PluginManifest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String uuid, @JsonKey(name: 'Name')  String name, @JsonKey(name: 'Description')  String description, @JsonKey(name: 'Icon')  String icon, @JsonKey(name: 'Version')  String version, @JsonKey(name: 'SDKVersion')  int sdkVersion, @JsonKey(name: 'CodePath')  String codePath, @JsonKey(name: 'Actions')  List<ManifestAction> actions, @JsonKey(name: 'OS')  List<ManifestOS> os, @JsonKey(name: 'Software')  ManifestSoftware software, @JsonKey(name: 'Author')  String? author, @JsonKey(name: 'CodePathMac')  String? codePathMac, @JsonKey(name: 'CodePathWin')  String? codePathWin, @JsonKey(name: 'Category')  String? category, @JsonKey(name: 'CategoryIcon')  String? categoryIcon, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize')  List<int>? defaultWindowSize, @JsonKey(name: 'URL')  String? url, @JsonKey(name: 'ApplicationsToMonitor')  ManifestApplicationsToMonitor? applicationsToMonitor, @JsonKey(name: 'Profiles')  List<ManifestProfile>? profiles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PluginManifest() when $default != null:
return $default(_that.uuid,_that.name,_that.description,_that.icon,_that.version,_that.sdkVersion,_that.codePath,_that.actions,_that.os,_that.software,_that.author,_that.codePathMac,_that.codePathWin,_that.category,_that.categoryIcon,_that.propertyInspectorPath,_that.defaultWindowSize,_that.url,_that.applicationsToMonitor,_that.profiles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String uuid, @JsonKey(name: 'Name')  String name, @JsonKey(name: 'Description')  String description, @JsonKey(name: 'Icon')  String icon, @JsonKey(name: 'Version')  String version, @JsonKey(name: 'SDKVersion')  int sdkVersion, @JsonKey(name: 'CodePath')  String codePath, @JsonKey(name: 'Actions')  List<ManifestAction> actions, @JsonKey(name: 'OS')  List<ManifestOS> os, @JsonKey(name: 'Software')  ManifestSoftware software, @JsonKey(name: 'Author')  String? author, @JsonKey(name: 'CodePathMac')  String? codePathMac, @JsonKey(name: 'CodePathWin')  String? codePathWin, @JsonKey(name: 'Category')  String? category, @JsonKey(name: 'CategoryIcon')  String? categoryIcon, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize')  List<int>? defaultWindowSize, @JsonKey(name: 'URL')  String? url, @JsonKey(name: 'ApplicationsToMonitor')  ManifestApplicationsToMonitor? applicationsToMonitor, @JsonKey(name: 'Profiles')  List<ManifestProfile>? profiles)  $default,) {final _that = this;
switch (_that) {
case _PluginManifest():
return $default(_that.uuid,_that.name,_that.description,_that.icon,_that.version,_that.sdkVersion,_that.codePath,_that.actions,_that.os,_that.software,_that.author,_that.codePathMac,_that.codePathWin,_that.category,_that.categoryIcon,_that.propertyInspectorPath,_that.defaultWindowSize,_that.url,_that.applicationsToMonitor,_that.profiles);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'UUID')  String uuid, @JsonKey(name: 'Name')  String name, @JsonKey(name: 'Description')  String description, @JsonKey(name: 'Icon')  String icon, @JsonKey(name: 'Version')  String version, @JsonKey(name: 'SDKVersion')  int sdkVersion, @JsonKey(name: 'CodePath')  String codePath, @JsonKey(name: 'Actions')  List<ManifestAction> actions, @JsonKey(name: 'OS')  List<ManifestOS> os, @JsonKey(name: 'Software')  ManifestSoftware software, @JsonKey(name: 'Author')  String? author, @JsonKey(name: 'CodePathMac')  String? codePathMac, @JsonKey(name: 'CodePathWin')  String? codePathWin, @JsonKey(name: 'Category')  String? category, @JsonKey(name: 'CategoryIcon')  String? categoryIcon, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize')  List<int>? defaultWindowSize, @JsonKey(name: 'URL')  String? url, @JsonKey(name: 'ApplicationsToMonitor')  ManifestApplicationsToMonitor? applicationsToMonitor, @JsonKey(name: 'Profiles')  List<ManifestProfile>? profiles)?  $default,) {final _that = this;
switch (_that) {
case _PluginManifest() when $default != null:
return $default(_that.uuid,_that.name,_that.description,_that.icon,_that.version,_that.sdkVersion,_that.codePath,_that.actions,_that.os,_that.software,_that.author,_that.codePathMac,_that.codePathWin,_that.category,_that.categoryIcon,_that.propertyInspectorPath,_that.defaultWindowSize,_that.url,_that.applicationsToMonitor,_that.profiles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PluginManifest extends PluginManifest with DiagnosticableTreeMixin {
  const _PluginManifest({@JsonKey(name: 'UUID') required this.uuid, @JsonKey(name: 'Name') required this.name, @JsonKey(name: 'Description') required this.description, @JsonKey(name: 'Icon') required this.icon, @JsonKey(name: 'Version') required this.version, @JsonKey(name: 'SDKVersion') this.sdkVersion = 2, @JsonKey(name: 'CodePath') required this.codePath, @JsonKey(name: 'Actions') required final  List<ManifestAction> actions, @JsonKey(name: 'OS') required final  List<ManifestOS> os, @JsonKey(name: 'Software') required this.software, @JsonKey(name: 'Author') this.author, @JsonKey(name: 'CodePathMac') this.codePathMac, @JsonKey(name: 'CodePathWin') this.codePathWin, @JsonKey(name: 'Category') this.category, @JsonKey(name: 'CategoryIcon') this.categoryIcon, @JsonKey(name: 'PropertyInspectorPath') this.propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize') final  List<int>? defaultWindowSize, @JsonKey(name: 'URL') this.url, @JsonKey(name: 'ApplicationsToMonitor') this.applicationsToMonitor, @JsonKey(name: 'Profiles') final  List<ManifestProfile>? profiles}): _actions = actions,_os = os,_defaultWindowSize = defaultWindowSize,_profiles = profiles,super._();
  factory _PluginManifest.fromJson(Map<String, dynamic> json) => _$PluginManifestFromJson(json);

@override@JsonKey(name: 'UUID') final  String uuid;
@override@JsonKey(name: 'Name') final  String name;
@override@JsonKey(name: 'Description') final  String description;
@override@JsonKey(name: 'Icon') final  String icon;
@override@JsonKey(name: 'Version') final  String version;
@override@JsonKey(name: 'SDKVersion') final  int sdkVersion;
@override@JsonKey(name: 'CodePath') final  String codePath;
 final  List<ManifestAction> _actions;
@override@JsonKey(name: 'Actions') List<ManifestAction> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}

 final  List<ManifestOS> _os;
@override@JsonKey(name: 'OS') List<ManifestOS> get os {
  if (_os is EqualUnmodifiableListView) return _os;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_os);
}

@override@JsonKey(name: 'Software') final  ManifestSoftware software;
@override@JsonKey(name: 'Author') final  String? author;
@override@JsonKey(name: 'CodePathMac') final  String? codePathMac;
@override@JsonKey(name: 'CodePathWin') final  String? codePathWin;
@override@JsonKey(name: 'Category') final  String? category;
@override@JsonKey(name: 'CategoryIcon') final  String? categoryIcon;
@override@JsonKey(name: 'PropertyInspectorPath') final  String? propertyInspectorPath;
 final  List<int>? _defaultWindowSize;
@override@JsonKey(name: 'DefaultWindowSize') List<int>? get defaultWindowSize {
  final value = _defaultWindowSize;
  if (value == null) return null;
  if (_defaultWindowSize is EqualUnmodifiableListView) return _defaultWindowSize;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'URL') final  String? url;
@override@JsonKey(name: 'ApplicationsToMonitor') final  ManifestApplicationsToMonitor? applicationsToMonitor;
 final  List<ManifestProfile>? _profiles;
@override@JsonKey(name: 'Profiles') List<ManifestProfile>? get profiles {
  final value = _profiles;
  if (value == null) return null;
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PluginManifestCopyWith<_PluginManifest> get copyWith => __$PluginManifestCopyWithImpl<_PluginManifest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PluginManifestToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PluginManifest'))
    ..add(DiagnosticsProperty('uuid', uuid))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('icon', icon))..add(DiagnosticsProperty('version', version))..add(DiagnosticsProperty('sdkVersion', sdkVersion))..add(DiagnosticsProperty('codePath', codePath))..add(DiagnosticsProperty('actions', actions))..add(DiagnosticsProperty('os', os))..add(DiagnosticsProperty('software', software))..add(DiagnosticsProperty('author', author))..add(DiagnosticsProperty('codePathMac', codePathMac))..add(DiagnosticsProperty('codePathWin', codePathWin))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('categoryIcon', categoryIcon))..add(DiagnosticsProperty('propertyInspectorPath', propertyInspectorPath))..add(DiagnosticsProperty('defaultWindowSize', defaultWindowSize))..add(DiagnosticsProperty('url', url))..add(DiagnosticsProperty('applicationsToMonitor', applicationsToMonitor))..add(DiagnosticsProperty('profiles', profiles));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PluginManifest&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.version, version) || other.version == version)&&(identical(other.sdkVersion, sdkVersion) || other.sdkVersion == sdkVersion)&&(identical(other.codePath, codePath) || other.codePath == codePath)&&const DeepCollectionEquality().equals(other._actions, _actions)&&const DeepCollectionEquality().equals(other._os, _os)&&(identical(other.software, software) || other.software == software)&&(identical(other.author, author) || other.author == author)&&(identical(other.codePathMac, codePathMac) || other.codePathMac == codePathMac)&&(identical(other.codePathWin, codePathWin) || other.codePathWin == codePathWin)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.propertyInspectorPath, propertyInspectorPath) || other.propertyInspectorPath == propertyInspectorPath)&&const DeepCollectionEquality().equals(other._defaultWindowSize, _defaultWindowSize)&&(identical(other.url, url) || other.url == url)&&(identical(other.applicationsToMonitor, applicationsToMonitor) || other.applicationsToMonitor == applicationsToMonitor)&&const DeepCollectionEquality().equals(other._profiles, _profiles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,uuid,name,description,icon,version,sdkVersion,codePath,const DeepCollectionEquality().hash(_actions),const DeepCollectionEquality().hash(_os),software,author,codePathMac,codePathWin,category,categoryIcon,propertyInspectorPath,const DeepCollectionEquality().hash(_defaultWindowSize),url,applicationsToMonitor,const DeepCollectionEquality().hash(_profiles)]);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PluginManifest(uuid: $uuid, name: $name, description: $description, icon: $icon, version: $version, sdkVersion: $sdkVersion, codePath: $codePath, actions: $actions, os: $os, software: $software, author: $author, codePathMac: $codePathMac, codePathWin: $codePathWin, category: $category, categoryIcon: $categoryIcon, propertyInspectorPath: $propertyInspectorPath, defaultWindowSize: $defaultWindowSize, url: $url, applicationsToMonitor: $applicationsToMonitor, profiles: $profiles)';
}


}

/// @nodoc
abstract mixin class _$PluginManifestCopyWith<$Res> implements $PluginManifestCopyWith<$Res> {
  factory _$PluginManifestCopyWith(_PluginManifest value, $Res Function(_PluginManifest) _then) = __$PluginManifestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'UUID') String uuid,@JsonKey(name: 'Name') String name,@JsonKey(name: 'Description') String description,@JsonKey(name: 'Icon') String icon,@JsonKey(name: 'Version') String version,@JsonKey(name: 'SDKVersion') int sdkVersion,@JsonKey(name: 'CodePath') String codePath,@JsonKey(name: 'Actions') List<ManifestAction> actions,@JsonKey(name: 'OS') List<ManifestOS> os,@JsonKey(name: 'Software') ManifestSoftware software,@JsonKey(name: 'Author') String? author,@JsonKey(name: 'CodePathMac') String? codePathMac,@JsonKey(name: 'CodePathWin') String? codePathWin,@JsonKey(name: 'Category') String? category,@JsonKey(name: 'CategoryIcon') String? categoryIcon,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'DefaultWindowSize') List<int>? defaultWindowSize,@JsonKey(name: 'URL') String? url,@JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? applicationsToMonitor,@JsonKey(name: 'Profiles') List<ManifestProfile>? profiles
});


@override $ManifestSoftwareCopyWith<$Res> get software;@override $ManifestApplicationsToMonitorCopyWith<$Res>? get applicationsToMonitor;

}
/// @nodoc
class __$PluginManifestCopyWithImpl<$Res>
    implements _$PluginManifestCopyWith<$Res> {
  __$PluginManifestCopyWithImpl(this._self, this._then);

  final _PluginManifest _self;
  final $Res Function(_PluginManifest) _then;

/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? name = null,Object? description = null,Object? icon = null,Object? version = null,Object? sdkVersion = null,Object? codePath = null,Object? actions = null,Object? os = null,Object? software = null,Object? author = freezed,Object? codePathMac = freezed,Object? codePathWin = freezed,Object? category = freezed,Object? categoryIcon = freezed,Object? propertyInspectorPath = freezed,Object? defaultWindowSize = freezed,Object? url = freezed,Object? applicationsToMonitor = freezed,Object? profiles = freezed,}) {
  return _then(_PluginManifest(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,sdkVersion: null == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as int,codePath: null == codePath ? _self.codePath : codePath // ignore: cast_nullable_to_non_nullable
as String,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<ManifestAction>,os: null == os ? _self._os : os // ignore: cast_nullable_to_non_nullable
as List<ManifestOS>,software: null == software ? _self.software : software // ignore: cast_nullable_to_non_nullable
as ManifestSoftware,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,codePathMac: freezed == codePathMac ? _self.codePathMac : codePathMac // ignore: cast_nullable_to_non_nullable
as String?,codePathWin: freezed == codePathWin ? _self.codePathWin : codePathWin // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,defaultWindowSize: freezed == defaultWindowSize ? _self._defaultWindowSize : defaultWindowSize // ignore: cast_nullable_to_non_nullable
as List<int>?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,applicationsToMonitor: freezed == applicationsToMonitor ? _self.applicationsToMonitor : applicationsToMonitor // ignore: cast_nullable_to_non_nullable
as ManifestApplicationsToMonitor?,profiles: freezed == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<ManifestProfile>?,
  ));
}

/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestSoftwareCopyWith<$Res> get software {
  
  return $ManifestSoftwareCopyWith<$Res>(_self.software, (value) {
    return _then(_self.copyWith(software: value));
  });
}/// Create a copy of PluginManifest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestApplicationsToMonitorCopyWith<$Res>? get applicationsToMonitor {
    if (_self.applicationsToMonitor == null) {
    return null;
  }

  return $ManifestApplicationsToMonitorCopyWith<$Res>(_self.applicationsToMonitor!, (value) {
    return _then(_self.copyWith(applicationsToMonitor: value));
  });
}
}


/// @nodoc
mixin _$DeviceInfo implements DiagnosticableTreeMixin {

 DeviceApplication get application; DeviceColors get colors; double get devicePixelRatio; List<DeviceData> get devices; DevicePlugin get plugin;
/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<DeviceInfo> get copyWith => _$DeviceInfoCopyWithImpl<DeviceInfo>(this as DeviceInfo, _$identity);

  /// Serializes this DeviceInfo to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceInfo'))
    ..add(DiagnosticsProperty('application', application))..add(DiagnosticsProperty('colors', colors))..add(DiagnosticsProperty('devicePixelRatio', devicePixelRatio))..add(DiagnosticsProperty('devices', devices))..add(DiagnosticsProperty('plugin', plugin));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceInfo&&(identical(other.application, application) || other.application == application)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.devicePixelRatio, devicePixelRatio) || other.devicePixelRatio == devicePixelRatio)&&const DeepCollectionEquality().equals(other.devices, devices)&&(identical(other.plugin, plugin) || other.plugin == plugin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,application,colors,devicePixelRatio,const DeepCollectionEquality().hash(devices),plugin);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceInfo(application: $application, colors: $colors, devicePixelRatio: $devicePixelRatio, devices: $devices, plugin: $plugin)';
}


}

/// @nodoc
abstract mixin class $DeviceInfoCopyWith<$Res>  {
  factory $DeviceInfoCopyWith(DeviceInfo value, $Res Function(DeviceInfo) _then) = _$DeviceInfoCopyWithImpl;
@useResult
$Res call({
 DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<DeviceData> devices, DevicePlugin plugin
});


$DeviceApplicationCopyWith<$Res> get application;$DeviceColorsCopyWith<$Res> get colors;$DevicePluginCopyWith<$Res> get plugin;

}
/// @nodoc
class _$DeviceInfoCopyWithImpl<$Res>
    implements $DeviceInfoCopyWith<$Res> {
  _$DeviceInfoCopyWithImpl(this._self, this._then);

  final DeviceInfo _self;
  final $Res Function(DeviceInfo) _then;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? application = null,Object? colors = null,Object? devicePixelRatio = null,Object? devices = null,Object? plugin = null,}) {
  return _then(_self.copyWith(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as DeviceApplication,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as DeviceColors,devicePixelRatio: null == devicePixelRatio ? _self.devicePixelRatio : devicePixelRatio // ignore: cast_nullable_to_non_nullable
as double,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<DeviceData>,plugin: null == plugin ? _self.plugin : plugin // ignore: cast_nullable_to_non_nullable
as DevicePlugin,
  ));
}
/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceApplicationCopyWith<$Res> get application {
  
  return $DeviceApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceColorsCopyWith<$Res> get colors {
  
  return $DeviceColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DevicePluginCopyWith<$Res> get plugin {
  
  return $DevicePluginCopyWith<$Res>(_self.plugin, (value) {
    return _then(_self.copyWith(plugin: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeviceInfo].
extension DeviceInfoPatterns on DeviceInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceInfo value)  $default,){
final _that = this;
switch (_that) {
case _DeviceInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceInfo value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeviceApplication application,  DeviceColors colors,  double devicePixelRatio,  List<DeviceData> devices,  DevicePlugin plugin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.application,_that.colors,_that.devicePixelRatio,_that.devices,_that.plugin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeviceApplication application,  DeviceColors colors,  double devicePixelRatio,  List<DeviceData> devices,  DevicePlugin plugin)  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo():
return $default(_that.application,_that.colors,_that.devicePixelRatio,_that.devices,_that.plugin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeviceApplication application,  DeviceColors colors,  double devicePixelRatio,  List<DeviceData> devices,  DevicePlugin plugin)?  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.application,_that.colors,_that.devicePixelRatio,_that.devices,_that.plugin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceInfo with DiagnosticableTreeMixin implements DeviceInfo {
  const _DeviceInfo({required this.application, required this.colors, required this.devicePixelRatio, required final  List<DeviceData> devices, required this.plugin}): _devices = devices;
  factory _DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);

@override final  DeviceApplication application;
@override final  DeviceColors colors;
@override final  double devicePixelRatio;
 final  List<DeviceData> _devices;
@override List<DeviceData> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}

@override final  DevicePlugin plugin;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceInfoCopyWith<_DeviceInfo> get copyWith => __$DeviceInfoCopyWithImpl<_DeviceInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceInfoToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceInfo'))
    ..add(DiagnosticsProperty('application', application))..add(DiagnosticsProperty('colors', colors))..add(DiagnosticsProperty('devicePixelRatio', devicePixelRatio))..add(DiagnosticsProperty('devices', devices))..add(DiagnosticsProperty('plugin', plugin));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceInfo&&(identical(other.application, application) || other.application == application)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.devicePixelRatio, devicePixelRatio) || other.devicePixelRatio == devicePixelRatio)&&const DeepCollectionEquality().equals(other._devices, _devices)&&(identical(other.plugin, plugin) || other.plugin == plugin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,application,colors,devicePixelRatio,const DeepCollectionEquality().hash(_devices),plugin);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceInfo(application: $application, colors: $colors, devicePixelRatio: $devicePixelRatio, devices: $devices, plugin: $plugin)';
}


}

/// @nodoc
abstract mixin class _$DeviceInfoCopyWith<$Res> implements $DeviceInfoCopyWith<$Res> {
  factory _$DeviceInfoCopyWith(_DeviceInfo value, $Res Function(_DeviceInfo) _then) = __$DeviceInfoCopyWithImpl;
@override @useResult
$Res call({
 DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<DeviceData> devices, DevicePlugin plugin
});


@override $DeviceApplicationCopyWith<$Res> get application;@override $DeviceColorsCopyWith<$Res> get colors;@override $DevicePluginCopyWith<$Res> get plugin;

}
/// @nodoc
class __$DeviceInfoCopyWithImpl<$Res>
    implements _$DeviceInfoCopyWith<$Res> {
  __$DeviceInfoCopyWithImpl(this._self, this._then);

  final _DeviceInfo _self;
  final $Res Function(_DeviceInfo) _then;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,Object? colors = null,Object? devicePixelRatio = null,Object? devices = null,Object? plugin = null,}) {
  return _then(_DeviceInfo(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as DeviceApplication,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as DeviceColors,devicePixelRatio: null == devicePixelRatio ? _self.devicePixelRatio : devicePixelRatio // ignore: cast_nullable_to_non_nullable
as double,devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<DeviceData>,plugin: null == plugin ? _self.plugin : plugin // ignore: cast_nullable_to_non_nullable
as DevicePlugin,
  ));
}

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceApplicationCopyWith<$Res> get application {
  
  return $DeviceApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceColorsCopyWith<$Res> get colors {
  
  return $DeviceColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DevicePluginCopyWith<$Res> get plugin {
  
  return $DevicePluginCopyWith<$Res>(_self.plugin, (value) {
    return _then(_self.copyWith(plugin: value));
  });
}
}


/// @nodoc
mixin _$DeviceApplication implements DiagnosticableTreeMixin {

 String get font; String get language; String get platform; String get platformVersion; String get version;
/// Create a copy of DeviceApplication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceApplicationCopyWith<DeviceApplication> get copyWith => _$DeviceApplicationCopyWithImpl<DeviceApplication>(this as DeviceApplication, _$identity);

  /// Serializes this DeviceApplication to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceApplication'))
    ..add(DiagnosticsProperty('font', font))..add(DiagnosticsProperty('language', language))..add(DiagnosticsProperty('platform', platform))..add(DiagnosticsProperty('platformVersion', platformVersion))..add(DiagnosticsProperty('version', version));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceApplication&&(identical(other.font, font) || other.font == font)&&(identical(other.language, language) || other.language == language)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.platformVersion, platformVersion) || other.platformVersion == platformVersion)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,font,language,platform,platformVersion,version);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceApplication(font: $font, language: $language, platform: $platform, platformVersion: $platformVersion, version: $version)';
}


}

/// @nodoc
abstract mixin class $DeviceApplicationCopyWith<$Res>  {
  factory $DeviceApplicationCopyWith(DeviceApplication value, $Res Function(DeviceApplication) _then) = _$DeviceApplicationCopyWithImpl;
@useResult
$Res call({
 String font, String language, String platform, String platformVersion, String version
});




}
/// @nodoc
class _$DeviceApplicationCopyWithImpl<$Res>
    implements $DeviceApplicationCopyWith<$Res> {
  _$DeviceApplicationCopyWithImpl(this._self, this._then);

  final DeviceApplication _self;
  final $Res Function(DeviceApplication) _then;

/// Create a copy of DeviceApplication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? font = null,Object? language = null,Object? platform = null,Object? platformVersion = null,Object? version = null,}) {
  return _then(_self.copyWith(
font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,platformVersion: null == platformVersion ? _self.platformVersion : platformVersion // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceApplication].
extension DeviceApplicationPatterns on DeviceApplication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceApplication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceApplication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceApplication value)  $default,){
final _that = this;
switch (_that) {
case _DeviceApplication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceApplication value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceApplication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String font,  String language,  String platform,  String platformVersion,  String version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceApplication() when $default != null:
return $default(_that.font,_that.language,_that.platform,_that.platformVersion,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String font,  String language,  String platform,  String platformVersion,  String version)  $default,) {final _that = this;
switch (_that) {
case _DeviceApplication():
return $default(_that.font,_that.language,_that.platform,_that.platformVersion,_that.version);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String font,  String language,  String platform,  String platformVersion,  String version)?  $default,) {final _that = this;
switch (_that) {
case _DeviceApplication() when $default != null:
return $default(_that.font,_that.language,_that.platform,_that.platformVersion,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceApplication with DiagnosticableTreeMixin implements DeviceApplication {
  const _DeviceApplication({required this.font, required this.language, required this.platform, required this.platformVersion, required this.version});
  factory _DeviceApplication.fromJson(Map<String, dynamic> json) => _$DeviceApplicationFromJson(json);

@override final  String font;
@override final  String language;
@override final  String platform;
@override final  String platformVersion;
@override final  String version;

/// Create a copy of DeviceApplication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceApplicationCopyWith<_DeviceApplication> get copyWith => __$DeviceApplicationCopyWithImpl<_DeviceApplication>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceApplicationToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceApplication'))
    ..add(DiagnosticsProperty('font', font))..add(DiagnosticsProperty('language', language))..add(DiagnosticsProperty('platform', platform))..add(DiagnosticsProperty('platformVersion', platformVersion))..add(DiagnosticsProperty('version', version));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceApplication&&(identical(other.font, font) || other.font == font)&&(identical(other.language, language) || other.language == language)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.platformVersion, platformVersion) || other.platformVersion == platformVersion)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,font,language,platform,platformVersion,version);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceApplication(font: $font, language: $language, platform: $platform, platformVersion: $platformVersion, version: $version)';
}


}

/// @nodoc
abstract mixin class _$DeviceApplicationCopyWith<$Res> implements $DeviceApplicationCopyWith<$Res> {
  factory _$DeviceApplicationCopyWith(_DeviceApplication value, $Res Function(_DeviceApplication) _then) = __$DeviceApplicationCopyWithImpl;
@override @useResult
$Res call({
 String font, String language, String platform, String platformVersion, String version
});




}
/// @nodoc
class __$DeviceApplicationCopyWithImpl<$Res>
    implements _$DeviceApplicationCopyWith<$Res> {
  __$DeviceApplicationCopyWithImpl(this._self, this._then);

  final _DeviceApplication _self;
  final $Res Function(_DeviceApplication) _then;

/// Create a copy of DeviceApplication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? font = null,Object? language = null,Object? platform = null,Object? platformVersion = null,Object? version = null,}) {
  return _then(_DeviceApplication(
font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,platformVersion: null == platformVersion ? _self.platformVersion : platformVersion // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DeviceColors implements DiagnosticableTreeMixin {

 String? get buttonMouseOverBackgroundColor; String? get buttonPressedBackgroundColor; String? get buttonPressedBorderColor; String? get buttonPressedTextColor; String? get highlightColor;
/// Create a copy of DeviceColors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceColorsCopyWith<DeviceColors> get copyWith => _$DeviceColorsCopyWithImpl<DeviceColors>(this as DeviceColors, _$identity);

  /// Serializes this DeviceColors to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceColors'))
    ..add(DiagnosticsProperty('buttonMouseOverBackgroundColor', buttonMouseOverBackgroundColor))..add(DiagnosticsProperty('buttonPressedBackgroundColor', buttonPressedBackgroundColor))..add(DiagnosticsProperty('buttonPressedBorderColor', buttonPressedBorderColor))..add(DiagnosticsProperty('buttonPressedTextColor', buttonPressedTextColor))..add(DiagnosticsProperty('highlightColor', highlightColor));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceColors&&(identical(other.buttonMouseOverBackgroundColor, buttonMouseOverBackgroundColor) || other.buttonMouseOverBackgroundColor == buttonMouseOverBackgroundColor)&&(identical(other.buttonPressedBackgroundColor, buttonPressedBackgroundColor) || other.buttonPressedBackgroundColor == buttonPressedBackgroundColor)&&(identical(other.buttonPressedBorderColor, buttonPressedBorderColor) || other.buttonPressedBorderColor == buttonPressedBorderColor)&&(identical(other.buttonPressedTextColor, buttonPressedTextColor) || other.buttonPressedTextColor == buttonPressedTextColor)&&(identical(other.highlightColor, highlightColor) || other.highlightColor == highlightColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buttonMouseOverBackgroundColor,buttonPressedBackgroundColor,buttonPressedBorderColor,buttonPressedTextColor,highlightColor);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceColors(buttonMouseOverBackgroundColor: $buttonMouseOverBackgroundColor, buttonPressedBackgroundColor: $buttonPressedBackgroundColor, buttonPressedBorderColor: $buttonPressedBorderColor, buttonPressedTextColor: $buttonPressedTextColor, highlightColor: $highlightColor)';
}


}

/// @nodoc
abstract mixin class $DeviceColorsCopyWith<$Res>  {
  factory $DeviceColorsCopyWith(DeviceColors value, $Res Function(DeviceColors) _then) = _$DeviceColorsCopyWithImpl;
@useResult
$Res call({
 String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor
});




}
/// @nodoc
class _$DeviceColorsCopyWithImpl<$Res>
    implements $DeviceColorsCopyWith<$Res> {
  _$DeviceColorsCopyWithImpl(this._self, this._then);

  final DeviceColors _self;
  final $Res Function(DeviceColors) _then;

/// Create a copy of DeviceColors
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buttonMouseOverBackgroundColor = freezed,Object? buttonPressedBackgroundColor = freezed,Object? buttonPressedBorderColor = freezed,Object? buttonPressedTextColor = freezed,Object? highlightColor = freezed,}) {
  return _then(_self.copyWith(
buttonMouseOverBackgroundColor: freezed == buttonMouseOverBackgroundColor ? _self.buttonMouseOverBackgroundColor : buttonMouseOverBackgroundColor // ignore: cast_nullable_to_non_nullable
as String?,buttonPressedBackgroundColor: freezed == buttonPressedBackgroundColor ? _self.buttonPressedBackgroundColor : buttonPressedBackgroundColor // ignore: cast_nullable_to_non_nullable
as String?,buttonPressedBorderColor: freezed == buttonPressedBorderColor ? _self.buttonPressedBorderColor : buttonPressedBorderColor // ignore: cast_nullable_to_non_nullable
as String?,buttonPressedTextColor: freezed == buttonPressedTextColor ? _self.buttonPressedTextColor : buttonPressedTextColor // ignore: cast_nullable_to_non_nullable
as String?,highlightColor: freezed == highlightColor ? _self.highlightColor : highlightColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceColors].
extension DeviceColorsPatterns on DeviceColors {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceColors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceColors() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceColors value)  $default,){
final _that = this;
switch (_that) {
case _DeviceColors():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceColors value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceColors() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? buttonMouseOverBackgroundColor,  String? buttonPressedBackgroundColor,  String? buttonPressedBorderColor,  String? buttonPressedTextColor,  String? highlightColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceColors() when $default != null:
return $default(_that.buttonMouseOverBackgroundColor,_that.buttonPressedBackgroundColor,_that.buttonPressedBorderColor,_that.buttonPressedTextColor,_that.highlightColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? buttonMouseOverBackgroundColor,  String? buttonPressedBackgroundColor,  String? buttonPressedBorderColor,  String? buttonPressedTextColor,  String? highlightColor)  $default,) {final _that = this;
switch (_that) {
case _DeviceColors():
return $default(_that.buttonMouseOverBackgroundColor,_that.buttonPressedBackgroundColor,_that.buttonPressedBorderColor,_that.buttonPressedTextColor,_that.highlightColor);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? buttonMouseOverBackgroundColor,  String? buttonPressedBackgroundColor,  String? buttonPressedBorderColor,  String? buttonPressedTextColor,  String? highlightColor)?  $default,) {final _that = this;
switch (_that) {
case _DeviceColors() when $default != null:
return $default(_that.buttonMouseOverBackgroundColor,_that.buttonPressedBackgroundColor,_that.buttonPressedBorderColor,_that.buttonPressedTextColor,_that.highlightColor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceColors with DiagnosticableTreeMixin implements DeviceColors {
  const _DeviceColors({this.buttonMouseOverBackgroundColor, this.buttonPressedBackgroundColor, this.buttonPressedBorderColor, this.buttonPressedTextColor, this.highlightColor});
  factory _DeviceColors.fromJson(Map<String, dynamic> json) => _$DeviceColorsFromJson(json);

@override final  String? buttonMouseOverBackgroundColor;
@override final  String? buttonPressedBackgroundColor;
@override final  String? buttonPressedBorderColor;
@override final  String? buttonPressedTextColor;
@override final  String? highlightColor;

/// Create a copy of DeviceColors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceColorsCopyWith<_DeviceColors> get copyWith => __$DeviceColorsCopyWithImpl<_DeviceColors>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceColorsToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceColors'))
    ..add(DiagnosticsProperty('buttonMouseOverBackgroundColor', buttonMouseOverBackgroundColor))..add(DiagnosticsProperty('buttonPressedBackgroundColor', buttonPressedBackgroundColor))..add(DiagnosticsProperty('buttonPressedBorderColor', buttonPressedBorderColor))..add(DiagnosticsProperty('buttonPressedTextColor', buttonPressedTextColor))..add(DiagnosticsProperty('highlightColor', highlightColor));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceColors&&(identical(other.buttonMouseOverBackgroundColor, buttonMouseOverBackgroundColor) || other.buttonMouseOverBackgroundColor == buttonMouseOverBackgroundColor)&&(identical(other.buttonPressedBackgroundColor, buttonPressedBackgroundColor) || other.buttonPressedBackgroundColor == buttonPressedBackgroundColor)&&(identical(other.buttonPressedBorderColor, buttonPressedBorderColor) || other.buttonPressedBorderColor == buttonPressedBorderColor)&&(identical(other.buttonPressedTextColor, buttonPressedTextColor) || other.buttonPressedTextColor == buttonPressedTextColor)&&(identical(other.highlightColor, highlightColor) || other.highlightColor == highlightColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buttonMouseOverBackgroundColor,buttonPressedBackgroundColor,buttonPressedBorderColor,buttonPressedTextColor,highlightColor);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceColors(buttonMouseOverBackgroundColor: $buttonMouseOverBackgroundColor, buttonPressedBackgroundColor: $buttonPressedBackgroundColor, buttonPressedBorderColor: $buttonPressedBorderColor, buttonPressedTextColor: $buttonPressedTextColor, highlightColor: $highlightColor)';
}


}

/// @nodoc
abstract mixin class _$DeviceColorsCopyWith<$Res> implements $DeviceColorsCopyWith<$Res> {
  factory _$DeviceColorsCopyWith(_DeviceColors value, $Res Function(_DeviceColors) _then) = __$DeviceColorsCopyWithImpl;
@override @useResult
$Res call({
 String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor
});




}
/// @nodoc
class __$DeviceColorsCopyWithImpl<$Res>
    implements _$DeviceColorsCopyWith<$Res> {
  __$DeviceColorsCopyWithImpl(this._self, this._then);

  final _DeviceColors _self;
  final $Res Function(_DeviceColors) _then;

/// Create a copy of DeviceColors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buttonMouseOverBackgroundColor = freezed,Object? buttonPressedBackgroundColor = freezed,Object? buttonPressedBorderColor = freezed,Object? buttonPressedTextColor = freezed,Object? highlightColor = freezed,}) {
  return _then(_DeviceColors(
buttonMouseOverBackgroundColor: freezed == buttonMouseOverBackgroundColor ? _self.buttonMouseOverBackgroundColor : buttonMouseOverBackgroundColor // ignore: cast_nullable_to_non_nullable
as String?,buttonPressedBackgroundColor: freezed == buttonPressedBackgroundColor ? _self.buttonPressedBackgroundColor : buttonPressedBackgroundColor // ignore: cast_nullable_to_non_nullable
as String?,buttonPressedBorderColor: freezed == buttonPressedBorderColor ? _self.buttonPressedBorderColor : buttonPressedBorderColor // ignore: cast_nullable_to_non_nullable
as String?,buttonPressedTextColor: freezed == buttonPressedTextColor ? _self.buttonPressedTextColor : buttonPressedTextColor // ignore: cast_nullable_to_non_nullable
as String?,highlightColor: freezed == highlightColor ? _self.highlightColor : highlightColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DeviceData implements DiagnosticableTreeMixin {

 String get id; String get name; DeviceSize get size; DeviceType get type;
/// Create a copy of DeviceData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceDataCopyWith<DeviceData> get copyWith => _$DeviceDataCopyWithImpl<DeviceData>(this as DeviceData, _$identity);

  /// Serializes this DeviceData to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceData'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('size', size))..add(DiagnosticsProperty('type', type));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,size,type);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceData(id: $id, name: $name, size: $size, type: $type)';
}


}

/// @nodoc
abstract mixin class $DeviceDataCopyWith<$Res>  {
  factory $DeviceDataCopyWith(DeviceData value, $Res Function(DeviceData) _then) = _$DeviceDataCopyWithImpl;
@useResult
$Res call({
 String id, String name, DeviceSize size, DeviceType type
});


$DeviceSizeCopyWith<$Res> get size;

}
/// @nodoc
class _$DeviceDataCopyWithImpl<$Res>
    implements $DeviceDataCopyWith<$Res> {
  _$DeviceDataCopyWithImpl(this._self, this._then);

  final DeviceData _self;
  final $Res Function(DeviceData) _then;

/// Create a copy of DeviceData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? size = null,Object? type = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as DeviceSize,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DeviceType,
  ));
}
/// Create a copy of DeviceData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSizeCopyWith<$Res> get size {
  
  return $DeviceSizeCopyWith<$Res>(_self.size, (value) {
    return _then(_self.copyWith(size: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeviceData].
extension DeviceDataPatterns on DeviceData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceData value)  $default,){
final _that = this;
switch (_that) {
case _DeviceData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceData value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DeviceSize size,  DeviceType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceData() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DeviceSize size,  DeviceType type)  $default,) {final _that = this;
switch (_that) {
case _DeviceData():
return $default(_that.id,_that.name,_that.size,_that.type);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DeviceSize size,  DeviceType type)?  $default,) {final _that = this;
switch (_that) {
case _DeviceData() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceData extends DeviceData with DiagnosticableTreeMixin {
  const _DeviceData({required this.id, required this.name, required this.size, required this.type}): super._();
  factory _DeviceData.fromJson(Map<String, dynamic> json) => _$DeviceDataFromJson(json);

@override final  String id;
@override final  String name;
@override final  DeviceSize size;
@override final  DeviceType type;

/// Create a copy of DeviceData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceDataCopyWith<_DeviceData> get copyWith => __$DeviceDataCopyWithImpl<_DeviceData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceDataToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceData'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('size', size))..add(DiagnosticsProperty('type', type));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,size,type);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceData(id: $id, name: $name, size: $size, type: $type)';
}


}

/// @nodoc
abstract mixin class _$DeviceDataCopyWith<$Res> implements $DeviceDataCopyWith<$Res> {
  factory _$DeviceDataCopyWith(_DeviceData value, $Res Function(_DeviceData) _then) = __$DeviceDataCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DeviceSize size, DeviceType type
});


@override $DeviceSizeCopyWith<$Res> get size;

}
/// @nodoc
class __$DeviceDataCopyWithImpl<$Res>
    implements _$DeviceDataCopyWith<$Res> {
  __$DeviceDataCopyWithImpl(this._self, this._then);

  final _DeviceData _self;
  final $Res Function(_DeviceData) _then;

/// Create a copy of DeviceData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? size = null,Object? type = null,}) {
  return _then(_DeviceData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as DeviceSize,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DeviceType,
  ));
}

/// Create a copy of DeviceData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSizeCopyWith<$Res> get size {
  
  return $DeviceSizeCopyWith<$Res>(_self.size, (value) {
    return _then(_self.copyWith(size: value));
  });
}
}


/// @nodoc
mixin _$DeviceSize implements DiagnosticableTreeMixin {

 int get columns; int get rows;
/// Create a copy of DeviceSize
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceSizeCopyWith<DeviceSize> get copyWith => _$DeviceSizeCopyWithImpl<DeviceSize>(this as DeviceSize, _$identity);

  /// Serializes this DeviceSize to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceSize'))
    ..add(DiagnosticsProperty('columns', columns))..add(DiagnosticsProperty('rows', rows));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceSize&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,columns,rows);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceSize(columns: $columns, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $DeviceSizeCopyWith<$Res>  {
  factory $DeviceSizeCopyWith(DeviceSize value, $Res Function(DeviceSize) _then) = _$DeviceSizeCopyWithImpl;
@useResult
$Res call({
 int columns, int rows
});




}
/// @nodoc
class _$DeviceSizeCopyWithImpl<$Res>
    implements $DeviceSizeCopyWith<$Res> {
  _$DeviceSizeCopyWithImpl(this._self, this._then);

  final DeviceSize _self;
  final $Res Function(DeviceSize) _then;

/// Create a copy of DeviceSize
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? columns = null,Object? rows = null,}) {
  return _then(_self.copyWith(
columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceSize].
extension DeviceSizePatterns on DeviceSize {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceSize value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceSize() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceSize value)  $default,){
final _that = this;
switch (_that) {
case _DeviceSize():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceSize value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceSize() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int columns,  int rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceSize() when $default != null:
return $default(_that.columns,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int columns,  int rows)  $default,) {final _that = this;
switch (_that) {
case _DeviceSize():
return $default(_that.columns,_that.rows);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int columns,  int rows)?  $default,) {final _that = this;
switch (_that) {
case _DeviceSize() when $default != null:
return $default(_that.columns,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceSize with DiagnosticableTreeMixin implements DeviceSize {
  const _DeviceSize({required this.columns, required this.rows});
  factory _DeviceSize.fromJson(Map<String, dynamic> json) => _$DeviceSizeFromJson(json);

@override final  int columns;
@override final  int rows;

/// Create a copy of DeviceSize
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceSizeCopyWith<_DeviceSize> get copyWith => __$DeviceSizeCopyWithImpl<_DeviceSize>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceSizeToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceSize'))
    ..add(DiagnosticsProperty('columns', columns))..add(DiagnosticsProperty('rows', rows));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceSize&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,columns,rows);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceSize(columns: $columns, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$DeviceSizeCopyWith<$Res> implements $DeviceSizeCopyWith<$Res> {
  factory _$DeviceSizeCopyWith(_DeviceSize value, $Res Function(_DeviceSize) _then) = __$DeviceSizeCopyWithImpl;
@override @useResult
$Res call({
 int columns, int rows
});




}
/// @nodoc
class __$DeviceSizeCopyWithImpl<$Res>
    implements _$DeviceSizeCopyWith<$Res> {
  __$DeviceSizeCopyWithImpl(this._self, this._then);

  final _DeviceSize _self;
  final $Res Function(_DeviceSize) _then;

/// Create a copy of DeviceSize
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? columns = null,Object? rows = null,}) {
  return _then(_DeviceSize(
columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DevicePlugin implements DiagnosticableTreeMixin {

 String get uuid; String get version;
/// Create a copy of DevicePlugin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicePluginCopyWith<DevicePlugin> get copyWith => _$DevicePluginCopyWithImpl<DevicePlugin>(this as DevicePlugin, _$identity);

  /// Serializes this DevicePlugin to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicePlugin'))
    ..add(DiagnosticsProperty('uuid', uuid))..add(DiagnosticsProperty('version', version));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicePlugin&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uuid,version);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicePlugin(uuid: $uuid, version: $version)';
}


}

/// @nodoc
abstract mixin class $DevicePluginCopyWith<$Res>  {
  factory $DevicePluginCopyWith(DevicePlugin value, $Res Function(DevicePlugin) _then) = _$DevicePluginCopyWithImpl;
@useResult
$Res call({
 String uuid, String version
});




}
/// @nodoc
class _$DevicePluginCopyWithImpl<$Res>
    implements $DevicePluginCopyWith<$Res> {
  _$DevicePluginCopyWithImpl(this._self, this._then);

  final DevicePlugin _self;
  final $Res Function(DevicePlugin) _then;

/// Create a copy of DevicePlugin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? version = null,}) {
  return _then(_self.copyWith(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DevicePlugin].
extension DevicePluginPatterns on DevicePlugin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DevicePlugin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DevicePlugin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DevicePlugin value)  $default,){
final _that = this;
switch (_that) {
case _DevicePlugin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DevicePlugin value)?  $default,){
final _that = this;
switch (_that) {
case _DevicePlugin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid,  String version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DevicePlugin() when $default != null:
return $default(_that.uuid,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid,  String version)  $default,) {final _that = this;
switch (_that) {
case _DevicePlugin():
return $default(_that.uuid,_that.version);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid,  String version)?  $default,) {final _that = this;
switch (_that) {
case _DevicePlugin() when $default != null:
return $default(_that.uuid,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DevicePlugin with DiagnosticableTreeMixin implements DevicePlugin {
  const _DevicePlugin({required this.uuid, required this.version});
  factory _DevicePlugin.fromJson(Map<String, dynamic> json) => _$DevicePluginFromJson(json);

@override final  String uuid;
@override final  String version;

/// Create a copy of DevicePlugin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DevicePluginCopyWith<_DevicePlugin> get copyWith => __$DevicePluginCopyWithImpl<_DevicePlugin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DevicePluginToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicePlugin'))
    ..add(DiagnosticsProperty('uuid', uuid))..add(DiagnosticsProperty('version', version));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DevicePlugin&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uuid,version);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicePlugin(uuid: $uuid, version: $version)';
}


}

/// @nodoc
abstract mixin class _$DevicePluginCopyWith<$Res> implements $DevicePluginCopyWith<$Res> {
  factory _$DevicePluginCopyWith(_DevicePlugin value, $Res Function(_DevicePlugin) _then) = __$DevicePluginCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String version
});




}
/// @nodoc
class __$DevicePluginCopyWithImpl<$Res>
    implements _$DevicePluginCopyWith<$Res> {
  __$DevicePluginCopyWithImpl(this._self, this._then);

  final _DevicePlugin _self;
  final $Res Function(_DevicePlugin) _then;

/// Create a copy of DevicePlugin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? version = null,}) {
  return _then(_DevicePlugin(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ManifestAction implements DiagnosticableTreeMixin {

@JsonKey(name: 'UUID') String get id;@JsonKey(name: 'Name') String get name;@JsonKey(name: 'States') List<ManifestState> get states;@JsonKey(name: 'Icon') String? get icon;@JsonKey(name: 'Tooltip') String? get tooltip;@JsonKey(name: 'Controllers') List<ControllerType> get controllers;@JsonKey(name: 'PropertyInspectorPath') String? get propertyInspectorPath;@JsonKey(name: 'SupportedInMultiActions') bool get supportedInMultiActions;@JsonKey(name: 'DisableCaching') bool get disableCaching;@JsonKey(name: 'DisableAutomaticStates') bool get disableAutomaticStates;@JsonKey(name: 'VisibleInActionsList') bool get visibleInActionsList;@JsonKey(name: 'UserTitleEnabled') bool get userTitleEnabled;@JsonKey(name: 'Encoder') ManifestEncoder? get encoder;@JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? get builder;
/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestActionCopyWith<ManifestAction> get copyWith => _$ManifestActionCopyWithImpl<ManifestAction>(this as ManifestAction, _$identity);

  /// Serializes this ManifestAction to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestAction'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('states', states))..add(DiagnosticsProperty('icon', icon))..add(DiagnosticsProperty('tooltip', tooltip))..add(DiagnosticsProperty('controllers', controllers))..add(DiagnosticsProperty('propertyInspectorPath', propertyInspectorPath))..add(DiagnosticsProperty('supportedInMultiActions', supportedInMultiActions))..add(DiagnosticsProperty('disableCaching', disableCaching))..add(DiagnosticsProperty('disableAutomaticStates', disableAutomaticStates))..add(DiagnosticsProperty('visibleInActionsList', visibleInActionsList))..add(DiagnosticsProperty('userTitleEnabled', userTitleEnabled))..add(DiagnosticsProperty('encoder', encoder))..add(DiagnosticsProperty('builder', builder));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestAction&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.states, states)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.tooltip, tooltip) || other.tooltip == tooltip)&&const DeepCollectionEquality().equals(other.controllers, controllers)&&(identical(other.propertyInspectorPath, propertyInspectorPath) || other.propertyInspectorPath == propertyInspectorPath)&&(identical(other.supportedInMultiActions, supportedInMultiActions) || other.supportedInMultiActions == supportedInMultiActions)&&(identical(other.disableCaching, disableCaching) || other.disableCaching == disableCaching)&&(identical(other.disableAutomaticStates, disableAutomaticStates) || other.disableAutomaticStates == disableAutomaticStates)&&(identical(other.visibleInActionsList, visibleInActionsList) || other.visibleInActionsList == visibleInActionsList)&&(identical(other.userTitleEnabled, userTitleEnabled) || other.userTitleEnabled == userTitleEnabled)&&(identical(other.encoder, encoder) || other.encoder == encoder)&&(identical(other.builder, builder) || other.builder == builder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(states),icon,tooltip,const DeepCollectionEquality().hash(controllers),propertyInspectorPath,supportedInMultiActions,disableCaching,disableAutomaticStates,visibleInActionsList,userTitleEnabled,encoder,builder);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestAction(id: $id, name: $name, states: $states, icon: $icon, tooltip: $tooltip, controllers: $controllers, propertyInspectorPath: $propertyInspectorPath, supportedInMultiActions: $supportedInMultiActions, disableCaching: $disableCaching, disableAutomaticStates: $disableAutomaticStates, visibleInActionsList: $visibleInActionsList, userTitleEnabled: $userTitleEnabled, encoder: $encoder, builder: $builder)';
}


}

/// @nodoc
abstract mixin class $ManifestActionCopyWith<$Res>  {
  factory $ManifestActionCopyWith(ManifestAction value, $Res Function(ManifestAction) _then) = _$ManifestActionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'UUID') String id,@JsonKey(name: 'Name') String name,@JsonKey(name: 'States') List<ManifestState> states,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'Tooltip') String? tooltip,@JsonKey(name: 'Controllers') List<ControllerType> controllers,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'SupportedInMultiActions') bool supportedInMultiActions,@JsonKey(name: 'DisableCaching') bool disableCaching,@JsonKey(name: 'DisableAutomaticStates') bool disableAutomaticStates,@JsonKey(name: 'VisibleInActionsList') bool visibleInActionsList,@JsonKey(name: 'UserTitleEnabled') bool userTitleEnabled,@JsonKey(name: 'Encoder') ManifestEncoder? encoder,@JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? builder
});


$ManifestEncoderCopyWith<$Res>? get encoder;

}
/// @nodoc
class _$ManifestActionCopyWithImpl<$Res>
    implements $ManifestActionCopyWith<$Res> {
  _$ManifestActionCopyWithImpl(this._self, this._then);

  final ManifestAction _self;
  final $Res Function(ManifestAction) _then;

/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? states = null,Object? icon = freezed,Object? tooltip = freezed,Object? controllers = null,Object? propertyInspectorPath = freezed,Object? supportedInMultiActions = null,Object? disableCaching = null,Object? disableAutomaticStates = null,Object? visibleInActionsList = null,Object? userTitleEnabled = null,Object? encoder = freezed,Object? builder = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as List<ManifestState>,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,tooltip: freezed == tooltip ? _self.tooltip : tooltip // ignore: cast_nullable_to_non_nullable
as String?,controllers: null == controllers ? _self.controllers : controllers // ignore: cast_nullable_to_non_nullable
as List<ControllerType>,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,supportedInMultiActions: null == supportedInMultiActions ? _self.supportedInMultiActions : supportedInMultiActions // ignore: cast_nullable_to_non_nullable
as bool,disableCaching: null == disableCaching ? _self.disableCaching : disableCaching // ignore: cast_nullable_to_non_nullable
as bool,disableAutomaticStates: null == disableAutomaticStates ? _self.disableAutomaticStates : disableAutomaticStates // ignore: cast_nullable_to_non_nullable
as bool,visibleInActionsList: null == visibleInActionsList ? _self.visibleInActionsList : visibleInActionsList // ignore: cast_nullable_to_non_nullable
as bool,userTitleEnabled: null == userTitleEnabled ? _self.userTitleEnabled : userTitleEnabled // ignore: cast_nullable_to_non_nullable
as bool,encoder: freezed == encoder ? _self.encoder : encoder // ignore: cast_nullable_to_non_nullable
as ManifestEncoder?,builder: freezed == builder ? _self.builder : builder // ignore: cast_nullable_to_non_nullable
as WidgetBuilder?,
  ));
}
/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestEncoderCopyWith<$Res>? get encoder {
    if (_self.encoder == null) {
    return null;
  }

  return $ManifestEncoderCopyWith<$Res>(_self.encoder!, (value) {
    return _then(_self.copyWith(encoder: value));
  });
}
}


/// Adds pattern-matching-related methods to [ManifestAction].
extension ManifestActionPatterns on ManifestAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestAction value)  $default,){
final _that = this;
switch (_that) {
case _ManifestAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestAction value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String id, @JsonKey(name: 'Name')  String name, @JsonKey(name: 'States')  List<ManifestState> states, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'Tooltip')  String? tooltip, @JsonKey(name: 'Controllers')  List<ControllerType> controllers, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions')  bool supportedInMultiActions, @JsonKey(name: 'DisableCaching')  bool disableCaching, @JsonKey(name: 'DisableAutomaticStates')  bool disableAutomaticStates, @JsonKey(name: 'VisibleInActionsList')  bool visibleInActionsList, @JsonKey(name: 'UserTitleEnabled')  bool userTitleEnabled, @JsonKey(name: 'Encoder')  ManifestEncoder? encoder, @JsonKey(includeFromJson: false, includeToJson: false)  WidgetBuilder? builder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestAction() when $default != null:
return $default(_that.id,_that.name,_that.states,_that.icon,_that.tooltip,_that.controllers,_that.propertyInspectorPath,_that.supportedInMultiActions,_that.disableCaching,_that.disableAutomaticStates,_that.visibleInActionsList,_that.userTitleEnabled,_that.encoder,_that.builder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String id, @JsonKey(name: 'Name')  String name, @JsonKey(name: 'States')  List<ManifestState> states, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'Tooltip')  String? tooltip, @JsonKey(name: 'Controllers')  List<ControllerType> controllers, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions')  bool supportedInMultiActions, @JsonKey(name: 'DisableCaching')  bool disableCaching, @JsonKey(name: 'DisableAutomaticStates')  bool disableAutomaticStates, @JsonKey(name: 'VisibleInActionsList')  bool visibleInActionsList, @JsonKey(name: 'UserTitleEnabled')  bool userTitleEnabled, @JsonKey(name: 'Encoder')  ManifestEncoder? encoder, @JsonKey(includeFromJson: false, includeToJson: false)  WidgetBuilder? builder)  $default,) {final _that = this;
switch (_that) {
case _ManifestAction():
return $default(_that.id,_that.name,_that.states,_that.icon,_that.tooltip,_that.controllers,_that.propertyInspectorPath,_that.supportedInMultiActions,_that.disableCaching,_that.disableAutomaticStates,_that.visibleInActionsList,_that.userTitleEnabled,_that.encoder,_that.builder);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'UUID')  String id, @JsonKey(name: 'Name')  String name, @JsonKey(name: 'States')  List<ManifestState> states, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'Tooltip')  String? tooltip, @JsonKey(name: 'Controllers')  List<ControllerType> controllers, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions')  bool supportedInMultiActions, @JsonKey(name: 'DisableCaching')  bool disableCaching, @JsonKey(name: 'DisableAutomaticStates')  bool disableAutomaticStates, @JsonKey(name: 'VisibleInActionsList')  bool visibleInActionsList, @JsonKey(name: 'UserTitleEnabled')  bool userTitleEnabled, @JsonKey(name: 'Encoder')  ManifestEncoder? encoder, @JsonKey(includeFromJson: false, includeToJson: false)  WidgetBuilder? builder)?  $default,) {final _that = this;
switch (_that) {
case _ManifestAction() when $default != null:
return $default(_that.id,_that.name,_that.states,_that.icon,_that.tooltip,_that.controllers,_that.propertyInspectorPath,_that.supportedInMultiActions,_that.disableCaching,_that.disableAutomaticStates,_that.visibleInActionsList,_that.userTitleEnabled,_that.encoder,_that.builder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestAction extends ManifestAction with DiagnosticableTreeMixin {
  const _ManifestAction({@JsonKey(name: 'UUID') required this.id, @JsonKey(name: 'Name') required this.name, @JsonKey(name: 'States') required final  List<ManifestState> states, @JsonKey(name: 'Icon') this.icon, @JsonKey(name: 'Tooltip') this.tooltip, @JsonKey(name: 'Controllers') final  List<ControllerType> controllers = const [ControllerType.keypad, ControllerType.encoder], @JsonKey(name: 'PropertyInspectorPath') this.propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions') this.supportedInMultiActions = true, @JsonKey(name: 'DisableCaching') this.disableCaching = false, @JsonKey(name: 'DisableAutomaticStates') this.disableAutomaticStates = false, @JsonKey(name: 'VisibleInActionsList') this.visibleInActionsList = true, @JsonKey(name: 'UserTitleEnabled') this.userTitleEnabled = true, @JsonKey(name: 'Encoder') this.encoder, @JsonKey(includeFromJson: false, includeToJson: false) this.builder}): _states = states,_controllers = controllers,super._();
  factory _ManifestAction.fromJson(Map<String, dynamic> json) => _$ManifestActionFromJson(json);

@override@JsonKey(name: 'UUID') final  String id;
@override@JsonKey(name: 'Name') final  String name;
 final  List<ManifestState> _states;
@override@JsonKey(name: 'States') List<ManifestState> get states {
  if (_states is EqualUnmodifiableListView) return _states;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_states);
}

@override@JsonKey(name: 'Icon') final  String? icon;
@override@JsonKey(name: 'Tooltip') final  String? tooltip;
 final  List<ControllerType> _controllers;
@override@JsonKey(name: 'Controllers') List<ControllerType> get controllers {
  if (_controllers is EqualUnmodifiableListView) return _controllers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_controllers);
}

@override@JsonKey(name: 'PropertyInspectorPath') final  String? propertyInspectorPath;
@override@JsonKey(name: 'SupportedInMultiActions') final  bool supportedInMultiActions;
@override@JsonKey(name: 'DisableCaching') final  bool disableCaching;
@override@JsonKey(name: 'DisableAutomaticStates') final  bool disableAutomaticStates;
@override@JsonKey(name: 'VisibleInActionsList') final  bool visibleInActionsList;
@override@JsonKey(name: 'UserTitleEnabled') final  bool userTitleEnabled;
@override@JsonKey(name: 'Encoder') final  ManifestEncoder? encoder;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  WidgetBuilder? builder;

/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestActionCopyWith<_ManifestAction> get copyWith => __$ManifestActionCopyWithImpl<_ManifestAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestActionToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestAction'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('states', states))..add(DiagnosticsProperty('icon', icon))..add(DiagnosticsProperty('tooltip', tooltip))..add(DiagnosticsProperty('controllers', controllers))..add(DiagnosticsProperty('propertyInspectorPath', propertyInspectorPath))..add(DiagnosticsProperty('supportedInMultiActions', supportedInMultiActions))..add(DiagnosticsProperty('disableCaching', disableCaching))..add(DiagnosticsProperty('disableAutomaticStates', disableAutomaticStates))..add(DiagnosticsProperty('visibleInActionsList', visibleInActionsList))..add(DiagnosticsProperty('userTitleEnabled', userTitleEnabled))..add(DiagnosticsProperty('encoder', encoder))..add(DiagnosticsProperty('builder', builder));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestAction&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._states, _states)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.tooltip, tooltip) || other.tooltip == tooltip)&&const DeepCollectionEquality().equals(other._controllers, _controllers)&&(identical(other.propertyInspectorPath, propertyInspectorPath) || other.propertyInspectorPath == propertyInspectorPath)&&(identical(other.supportedInMultiActions, supportedInMultiActions) || other.supportedInMultiActions == supportedInMultiActions)&&(identical(other.disableCaching, disableCaching) || other.disableCaching == disableCaching)&&(identical(other.disableAutomaticStates, disableAutomaticStates) || other.disableAutomaticStates == disableAutomaticStates)&&(identical(other.visibleInActionsList, visibleInActionsList) || other.visibleInActionsList == visibleInActionsList)&&(identical(other.userTitleEnabled, userTitleEnabled) || other.userTitleEnabled == userTitleEnabled)&&(identical(other.encoder, encoder) || other.encoder == encoder)&&(identical(other.builder, builder) || other.builder == builder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_states),icon,tooltip,const DeepCollectionEquality().hash(_controllers),propertyInspectorPath,supportedInMultiActions,disableCaching,disableAutomaticStates,visibleInActionsList,userTitleEnabled,encoder,builder);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestAction(id: $id, name: $name, states: $states, icon: $icon, tooltip: $tooltip, controllers: $controllers, propertyInspectorPath: $propertyInspectorPath, supportedInMultiActions: $supportedInMultiActions, disableCaching: $disableCaching, disableAutomaticStates: $disableAutomaticStates, visibleInActionsList: $visibleInActionsList, userTitleEnabled: $userTitleEnabled, encoder: $encoder, builder: $builder)';
}


}

/// @nodoc
abstract mixin class _$ManifestActionCopyWith<$Res> implements $ManifestActionCopyWith<$Res> {
  factory _$ManifestActionCopyWith(_ManifestAction value, $Res Function(_ManifestAction) _then) = __$ManifestActionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'UUID') String id,@JsonKey(name: 'Name') String name,@JsonKey(name: 'States') List<ManifestState> states,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'Tooltip') String? tooltip,@JsonKey(name: 'Controllers') List<ControllerType> controllers,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'SupportedInMultiActions') bool supportedInMultiActions,@JsonKey(name: 'DisableCaching') bool disableCaching,@JsonKey(name: 'DisableAutomaticStates') bool disableAutomaticStates,@JsonKey(name: 'VisibleInActionsList') bool visibleInActionsList,@JsonKey(name: 'UserTitleEnabled') bool userTitleEnabled,@JsonKey(name: 'Encoder') ManifestEncoder? encoder,@JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? builder
});


@override $ManifestEncoderCopyWith<$Res>? get encoder;

}
/// @nodoc
class __$ManifestActionCopyWithImpl<$Res>
    implements _$ManifestActionCopyWith<$Res> {
  __$ManifestActionCopyWithImpl(this._self, this._then);

  final _ManifestAction _self;
  final $Res Function(_ManifestAction) _then;

/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? states = null,Object? icon = freezed,Object? tooltip = freezed,Object? controllers = null,Object? propertyInspectorPath = freezed,Object? supportedInMultiActions = null,Object? disableCaching = null,Object? disableAutomaticStates = null,Object? visibleInActionsList = null,Object? userTitleEnabled = null,Object? encoder = freezed,Object? builder = freezed,}) {
  return _then(_ManifestAction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,states: null == states ? _self._states : states // ignore: cast_nullable_to_non_nullable
as List<ManifestState>,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,tooltip: freezed == tooltip ? _self.tooltip : tooltip // ignore: cast_nullable_to_non_nullable
as String?,controllers: null == controllers ? _self._controllers : controllers // ignore: cast_nullable_to_non_nullable
as List<ControllerType>,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,supportedInMultiActions: null == supportedInMultiActions ? _self.supportedInMultiActions : supportedInMultiActions // ignore: cast_nullable_to_non_nullable
as bool,disableCaching: null == disableCaching ? _self.disableCaching : disableCaching // ignore: cast_nullable_to_non_nullable
as bool,disableAutomaticStates: null == disableAutomaticStates ? _self.disableAutomaticStates : disableAutomaticStates // ignore: cast_nullable_to_non_nullable
as bool,visibleInActionsList: null == visibleInActionsList ? _self.visibleInActionsList : visibleInActionsList // ignore: cast_nullable_to_non_nullable
as bool,userTitleEnabled: null == userTitleEnabled ? _self.userTitleEnabled : userTitleEnabled // ignore: cast_nullable_to_non_nullable
as bool,encoder: freezed == encoder ? _self.encoder : encoder // ignore: cast_nullable_to_non_nullable
as ManifestEncoder?,builder: freezed == builder ? _self.builder : builder // ignore: cast_nullable_to_non_nullable
as WidgetBuilder?,
  ));
}

/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestEncoderCopyWith<$Res>? get encoder {
    if (_self.encoder == null) {
    return null;
  }

  return $ManifestEncoderCopyWith<$Res>(_self.encoder!, (value) {
    return _then(_self.copyWith(encoder: value));
  });
}
}


/// @nodoc
mixin _$ManifestApplicationsToMonitor implements DiagnosticableTreeMixin {

@JsonKey(name: 'mac') List<String>? get mac;@JsonKey(name: 'windows') List<String>? get windows;
/// Create a copy of ManifestApplicationsToMonitor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestApplicationsToMonitorCopyWith<ManifestApplicationsToMonitor> get copyWith => _$ManifestApplicationsToMonitorCopyWithImpl<ManifestApplicationsToMonitor>(this as ManifestApplicationsToMonitor, _$identity);

  /// Serializes this ManifestApplicationsToMonitor to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestApplicationsToMonitor'))
    ..add(DiagnosticsProperty('mac', mac))..add(DiagnosticsProperty('windows', windows));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestApplicationsToMonitor&&const DeepCollectionEquality().equals(other.mac, mac)&&const DeepCollectionEquality().equals(other.windows, windows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(mac),const DeepCollectionEquality().hash(windows));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestApplicationsToMonitor(mac: $mac, windows: $windows)';
}


}

/// @nodoc
abstract mixin class $ManifestApplicationsToMonitorCopyWith<$Res>  {
  factory $ManifestApplicationsToMonitorCopyWith(ManifestApplicationsToMonitor value, $Res Function(ManifestApplicationsToMonitor) _then) = _$ManifestApplicationsToMonitorCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'mac') List<String>? mac,@JsonKey(name: 'windows') List<String>? windows
});




}
/// @nodoc
class _$ManifestApplicationsToMonitorCopyWithImpl<$Res>
    implements $ManifestApplicationsToMonitorCopyWith<$Res> {
  _$ManifestApplicationsToMonitorCopyWithImpl(this._self, this._then);

  final ManifestApplicationsToMonitor _self;
  final $Res Function(ManifestApplicationsToMonitor) _then;

/// Create a copy of ManifestApplicationsToMonitor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mac = freezed,Object? windows = freezed,}) {
  return _then(_self.copyWith(
mac: freezed == mac ? _self.mac : mac // ignore: cast_nullable_to_non_nullable
as List<String>?,windows: freezed == windows ? _self.windows : windows // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestApplicationsToMonitor].
extension ManifestApplicationsToMonitorPatterns on ManifestApplicationsToMonitor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestApplicationsToMonitor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestApplicationsToMonitor value)  $default,){
final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestApplicationsToMonitor value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'mac')  List<String>? mac, @JsonKey(name: 'windows')  List<String>? windows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor() when $default != null:
return $default(_that.mac,_that.windows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'mac')  List<String>? mac, @JsonKey(name: 'windows')  List<String>? windows)  $default,) {final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor():
return $default(_that.mac,_that.windows);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'mac')  List<String>? mac, @JsonKey(name: 'windows')  List<String>? windows)?  $default,) {final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor() when $default != null:
return $default(_that.mac,_that.windows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestApplicationsToMonitor with DiagnosticableTreeMixin implements ManifestApplicationsToMonitor {
  const _ManifestApplicationsToMonitor({@JsonKey(name: 'mac') final  List<String>? mac, @JsonKey(name: 'windows') final  List<String>? windows}): _mac = mac,_windows = windows;
  factory _ManifestApplicationsToMonitor.fromJson(Map<String, dynamic> json) => _$ManifestApplicationsToMonitorFromJson(json);

 final  List<String>? _mac;
@override@JsonKey(name: 'mac') List<String>? get mac {
  final value = _mac;
  if (value == null) return null;
  if (_mac is EqualUnmodifiableListView) return _mac;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _windows;
@override@JsonKey(name: 'windows') List<String>? get windows {
  final value = _windows;
  if (value == null) return null;
  if (_windows is EqualUnmodifiableListView) return _windows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ManifestApplicationsToMonitor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestApplicationsToMonitorCopyWith<_ManifestApplicationsToMonitor> get copyWith => __$ManifestApplicationsToMonitorCopyWithImpl<_ManifestApplicationsToMonitor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestApplicationsToMonitorToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestApplicationsToMonitor'))
    ..add(DiagnosticsProperty('mac', mac))..add(DiagnosticsProperty('windows', windows));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestApplicationsToMonitor&&const DeepCollectionEquality().equals(other._mac, _mac)&&const DeepCollectionEquality().equals(other._windows, _windows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_mac),const DeepCollectionEquality().hash(_windows));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestApplicationsToMonitor(mac: $mac, windows: $windows)';
}


}

/// @nodoc
abstract mixin class _$ManifestApplicationsToMonitorCopyWith<$Res> implements $ManifestApplicationsToMonitorCopyWith<$Res> {
  factory _$ManifestApplicationsToMonitorCopyWith(_ManifestApplicationsToMonitor value, $Res Function(_ManifestApplicationsToMonitor) _then) = __$ManifestApplicationsToMonitorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'mac') List<String>? mac,@JsonKey(name: 'windows') List<String>? windows
});




}
/// @nodoc
class __$ManifestApplicationsToMonitorCopyWithImpl<$Res>
    implements _$ManifestApplicationsToMonitorCopyWith<$Res> {
  __$ManifestApplicationsToMonitorCopyWithImpl(this._self, this._then);

  final _ManifestApplicationsToMonitor _self;
  final $Res Function(_ManifestApplicationsToMonitor) _then;

/// Create a copy of ManifestApplicationsToMonitor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mac = freezed,Object? windows = freezed,}) {
  return _then(_ManifestApplicationsToMonitor(
mac: freezed == mac ? _self._mac : mac // ignore: cast_nullable_to_non_nullable
as List<String>?,windows: freezed == windows ? _self._windows : windows // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$ManifestEncoder implements DiagnosticableTreeMixin {

@JsonKey(name: 'layout') String get layout;@JsonKey(name: 'background') String? get background;@JsonKey(name: 'Icon') String? get icon;@JsonKey(name: 'StackColor') String? get stackColor;@JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? get triggerDescription;
/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestEncoderCopyWith<ManifestEncoder> get copyWith => _$ManifestEncoderCopyWithImpl<ManifestEncoder>(this as ManifestEncoder, _$identity);

  /// Serializes this ManifestEncoder to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestEncoder'))
    ..add(DiagnosticsProperty('layout', layout))..add(DiagnosticsProperty('background', background))..add(DiagnosticsProperty('icon', icon))..add(DiagnosticsProperty('stackColor', stackColor))..add(DiagnosticsProperty('triggerDescription', triggerDescription));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestEncoder&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.background, background) || other.background == background)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.stackColor, stackColor) || other.stackColor == stackColor)&&(identical(other.triggerDescription, triggerDescription) || other.triggerDescription == triggerDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,layout,background,icon,stackColor,triggerDescription);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestEncoder(layout: $layout, background: $background, icon: $icon, stackColor: $stackColor, triggerDescription: $triggerDescription)';
}


}

/// @nodoc
abstract mixin class $ManifestEncoderCopyWith<$Res>  {
  factory $ManifestEncoderCopyWith(ManifestEncoder value, $Res Function(ManifestEncoder) _then) = _$ManifestEncoderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'layout') String layout,@JsonKey(name: 'background') String? background,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'StackColor') String? stackColor,@JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? triggerDescription
});


$ManifestTriggerDescriptionCopyWith<$Res>? get triggerDescription;

}
/// @nodoc
class _$ManifestEncoderCopyWithImpl<$Res>
    implements $ManifestEncoderCopyWith<$Res> {
  _$ManifestEncoderCopyWithImpl(this._self, this._then);

  final ManifestEncoder _self;
  final $Res Function(ManifestEncoder) _then;

/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? layout = null,Object? background = freezed,Object? icon = freezed,Object? stackColor = freezed,Object? triggerDescription = freezed,}) {
  return _then(_self.copyWith(
layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as String,background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,stackColor: freezed == stackColor ? _self.stackColor : stackColor // ignore: cast_nullable_to_non_nullable
as String?,triggerDescription: freezed == triggerDescription ? _self.triggerDescription : triggerDescription // ignore: cast_nullable_to_non_nullable
as ManifestTriggerDescription?,
  ));
}
/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestTriggerDescriptionCopyWith<$Res>? get triggerDescription {
    if (_self.triggerDescription == null) {
    return null;
  }

  return $ManifestTriggerDescriptionCopyWith<$Res>(_self.triggerDescription!, (value) {
    return _then(_self.copyWith(triggerDescription: value));
  });
}
}


/// Adds pattern-matching-related methods to [ManifestEncoder].
extension ManifestEncoderPatterns on ManifestEncoder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestEncoder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestEncoder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestEncoder value)  $default,){
final _that = this;
switch (_that) {
case _ManifestEncoder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestEncoder value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestEncoder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'layout')  String layout, @JsonKey(name: 'background')  String? background, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'StackColor')  String? stackColor, @JsonKey(name: 'TriggerDescription')  ManifestTriggerDescription? triggerDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestEncoder() when $default != null:
return $default(_that.layout,_that.background,_that.icon,_that.stackColor,_that.triggerDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'layout')  String layout, @JsonKey(name: 'background')  String? background, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'StackColor')  String? stackColor, @JsonKey(name: 'TriggerDescription')  ManifestTriggerDescription? triggerDescription)  $default,) {final _that = this;
switch (_that) {
case _ManifestEncoder():
return $default(_that.layout,_that.background,_that.icon,_that.stackColor,_that.triggerDescription);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'layout')  String layout, @JsonKey(name: 'background')  String? background, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'StackColor')  String? stackColor, @JsonKey(name: 'TriggerDescription')  ManifestTriggerDescription? triggerDescription)?  $default,) {final _that = this;
switch (_that) {
case _ManifestEncoder() when $default != null:
return $default(_that.layout,_that.background,_that.icon,_that.stackColor,_that.triggerDescription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestEncoder with DiagnosticableTreeMixin implements ManifestEncoder {
  const _ManifestEncoder({@JsonKey(name: 'layout') this.layout = 'assets/layouts/canvas.json', @JsonKey(name: 'background') this.background, @JsonKey(name: 'Icon') this.icon, @JsonKey(name: 'StackColor') this.stackColor, @JsonKey(name: 'TriggerDescription') this.triggerDescription});
  factory _ManifestEncoder.fromJson(Map<String, dynamic> json) => _$ManifestEncoderFromJson(json);

@override@JsonKey(name: 'layout') final  String layout;
@override@JsonKey(name: 'background') final  String? background;
@override@JsonKey(name: 'Icon') final  String? icon;
@override@JsonKey(name: 'StackColor') final  String? stackColor;
@override@JsonKey(name: 'TriggerDescription') final  ManifestTriggerDescription? triggerDescription;

/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestEncoderCopyWith<_ManifestEncoder> get copyWith => __$ManifestEncoderCopyWithImpl<_ManifestEncoder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestEncoderToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestEncoder'))
    ..add(DiagnosticsProperty('layout', layout))..add(DiagnosticsProperty('background', background))..add(DiagnosticsProperty('icon', icon))..add(DiagnosticsProperty('stackColor', stackColor))..add(DiagnosticsProperty('triggerDescription', triggerDescription));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestEncoder&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.background, background) || other.background == background)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.stackColor, stackColor) || other.stackColor == stackColor)&&(identical(other.triggerDescription, triggerDescription) || other.triggerDescription == triggerDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,layout,background,icon,stackColor,triggerDescription);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestEncoder(layout: $layout, background: $background, icon: $icon, stackColor: $stackColor, triggerDescription: $triggerDescription)';
}


}

/// @nodoc
abstract mixin class _$ManifestEncoderCopyWith<$Res> implements $ManifestEncoderCopyWith<$Res> {
  factory _$ManifestEncoderCopyWith(_ManifestEncoder value, $Res Function(_ManifestEncoder) _then) = __$ManifestEncoderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'layout') String layout,@JsonKey(name: 'background') String? background,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'StackColor') String? stackColor,@JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? triggerDescription
});


@override $ManifestTriggerDescriptionCopyWith<$Res>? get triggerDescription;

}
/// @nodoc
class __$ManifestEncoderCopyWithImpl<$Res>
    implements _$ManifestEncoderCopyWith<$Res> {
  __$ManifestEncoderCopyWithImpl(this._self, this._then);

  final _ManifestEncoder _self;
  final $Res Function(_ManifestEncoder) _then;

/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? layout = null,Object? background = freezed,Object? icon = freezed,Object? stackColor = freezed,Object? triggerDescription = freezed,}) {
  return _then(_ManifestEncoder(
layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as String,background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,stackColor: freezed == stackColor ? _self.stackColor : stackColor // ignore: cast_nullable_to_non_nullable
as String?,triggerDescription: freezed == triggerDescription ? _self.triggerDescription : triggerDescription // ignore: cast_nullable_to_non_nullable
as ManifestTriggerDescription?,
  ));
}

/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestTriggerDescriptionCopyWith<$Res>? get triggerDescription {
    if (_self.triggerDescription == null) {
    return null;
  }

  return $ManifestTriggerDescriptionCopyWith<$Res>(_self.triggerDescription!, (value) {
    return _then(_self.copyWith(triggerDescription: value));
  });
}
}


/// @nodoc
mixin _$ManifestTriggerDescription implements DiagnosticableTreeMixin {

@JsonKey(name: 'Rotate') String? get rotate;@JsonKey(name: 'Push') String? get push;@JsonKey(name: 'Touch') String? get touch;@JsonKey(name: 'LongTouch') String? get longTouch;
/// Create a copy of ManifestTriggerDescription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestTriggerDescriptionCopyWith<ManifestTriggerDescription> get copyWith => _$ManifestTriggerDescriptionCopyWithImpl<ManifestTriggerDescription>(this as ManifestTriggerDescription, _$identity);

  /// Serializes this ManifestTriggerDescription to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestTriggerDescription'))
    ..add(DiagnosticsProperty('rotate', rotate))..add(DiagnosticsProperty('push', push))..add(DiagnosticsProperty('touch', touch))..add(DiagnosticsProperty('longTouch', longTouch));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestTriggerDescription&&(identical(other.rotate, rotate) || other.rotate == rotate)&&(identical(other.push, push) || other.push == push)&&(identical(other.touch, touch) || other.touch == touch)&&(identical(other.longTouch, longTouch) || other.longTouch == longTouch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rotate,push,touch,longTouch);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestTriggerDescription(rotate: $rotate, push: $push, touch: $touch, longTouch: $longTouch)';
}


}

/// @nodoc
abstract mixin class $ManifestTriggerDescriptionCopyWith<$Res>  {
  factory $ManifestTriggerDescriptionCopyWith(ManifestTriggerDescription value, $Res Function(ManifestTriggerDescription) _then) = _$ManifestTriggerDescriptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Rotate') String? rotate,@JsonKey(name: 'Push') String? push,@JsonKey(name: 'Touch') String? touch,@JsonKey(name: 'LongTouch') String? longTouch
});




}
/// @nodoc
class _$ManifestTriggerDescriptionCopyWithImpl<$Res>
    implements $ManifestTriggerDescriptionCopyWith<$Res> {
  _$ManifestTriggerDescriptionCopyWithImpl(this._self, this._then);

  final ManifestTriggerDescription _self;
  final $Res Function(ManifestTriggerDescription) _then;

/// Create a copy of ManifestTriggerDescription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rotate = freezed,Object? push = freezed,Object? touch = freezed,Object? longTouch = freezed,}) {
  return _then(_self.copyWith(
rotate: freezed == rotate ? _self.rotate : rotate // ignore: cast_nullable_to_non_nullable
as String?,push: freezed == push ? _self.push : push // ignore: cast_nullable_to_non_nullable
as String?,touch: freezed == touch ? _self.touch : touch // ignore: cast_nullable_to_non_nullable
as String?,longTouch: freezed == longTouch ? _self.longTouch : longTouch // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestTriggerDescription].
extension ManifestTriggerDescriptionPatterns on ManifestTriggerDescription {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestTriggerDescription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestTriggerDescription() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestTriggerDescription value)  $default,){
final _that = this;
switch (_that) {
case _ManifestTriggerDescription():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestTriggerDescription value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestTriggerDescription() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Rotate')  String? rotate, @JsonKey(name: 'Push')  String? push, @JsonKey(name: 'Touch')  String? touch, @JsonKey(name: 'LongTouch')  String? longTouch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestTriggerDescription() when $default != null:
return $default(_that.rotate,_that.push,_that.touch,_that.longTouch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Rotate')  String? rotate, @JsonKey(name: 'Push')  String? push, @JsonKey(name: 'Touch')  String? touch, @JsonKey(name: 'LongTouch')  String? longTouch)  $default,) {final _that = this;
switch (_that) {
case _ManifestTriggerDescription():
return $default(_that.rotate,_that.push,_that.touch,_that.longTouch);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Rotate')  String? rotate, @JsonKey(name: 'Push')  String? push, @JsonKey(name: 'Touch')  String? touch, @JsonKey(name: 'LongTouch')  String? longTouch)?  $default,) {final _that = this;
switch (_that) {
case _ManifestTriggerDescription() when $default != null:
return $default(_that.rotate,_that.push,_that.touch,_that.longTouch);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestTriggerDescription with DiagnosticableTreeMixin implements ManifestTriggerDescription {
  const _ManifestTriggerDescription({@JsonKey(name: 'Rotate') this.rotate, @JsonKey(name: 'Push') this.push, @JsonKey(name: 'Touch') this.touch, @JsonKey(name: 'LongTouch') this.longTouch});
  factory _ManifestTriggerDescription.fromJson(Map<String, dynamic> json) => _$ManifestTriggerDescriptionFromJson(json);

@override@JsonKey(name: 'Rotate') final  String? rotate;
@override@JsonKey(name: 'Push') final  String? push;
@override@JsonKey(name: 'Touch') final  String? touch;
@override@JsonKey(name: 'LongTouch') final  String? longTouch;

/// Create a copy of ManifestTriggerDescription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestTriggerDescriptionCopyWith<_ManifestTriggerDescription> get copyWith => __$ManifestTriggerDescriptionCopyWithImpl<_ManifestTriggerDescription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestTriggerDescriptionToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestTriggerDescription'))
    ..add(DiagnosticsProperty('rotate', rotate))..add(DiagnosticsProperty('push', push))..add(DiagnosticsProperty('touch', touch))..add(DiagnosticsProperty('longTouch', longTouch));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestTriggerDescription&&(identical(other.rotate, rotate) || other.rotate == rotate)&&(identical(other.push, push) || other.push == push)&&(identical(other.touch, touch) || other.touch == touch)&&(identical(other.longTouch, longTouch) || other.longTouch == longTouch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rotate,push,touch,longTouch);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestTriggerDescription(rotate: $rotate, push: $push, touch: $touch, longTouch: $longTouch)';
}


}

/// @nodoc
abstract mixin class _$ManifestTriggerDescriptionCopyWith<$Res> implements $ManifestTriggerDescriptionCopyWith<$Res> {
  factory _$ManifestTriggerDescriptionCopyWith(_ManifestTriggerDescription value, $Res Function(_ManifestTriggerDescription) _then) = __$ManifestTriggerDescriptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Rotate') String? rotate,@JsonKey(name: 'Push') String? push,@JsonKey(name: 'Touch') String? touch,@JsonKey(name: 'LongTouch') String? longTouch
});




}
/// @nodoc
class __$ManifestTriggerDescriptionCopyWithImpl<$Res>
    implements _$ManifestTriggerDescriptionCopyWith<$Res> {
  __$ManifestTriggerDescriptionCopyWithImpl(this._self, this._then);

  final _ManifestTriggerDescription _self;
  final $Res Function(_ManifestTriggerDescription) _then;

/// Create a copy of ManifestTriggerDescription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rotate = freezed,Object? push = freezed,Object? touch = freezed,Object? longTouch = freezed,}) {
  return _then(_ManifestTriggerDescription(
rotate: freezed == rotate ? _self.rotate : rotate // ignore: cast_nullable_to_non_nullable
as String?,push: freezed == push ? _self.push : push // ignore: cast_nullable_to_non_nullable
as String?,touch: freezed == touch ? _self.touch : touch // ignore: cast_nullable_to_non_nullable
as String?,longTouch: freezed == longTouch ? _self.longTouch : longTouch // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ManifestOS implements DiagnosticableTreeMixin {

@JsonKey(name: 'Platform') String get platform;@JsonKey(name: 'MinimumVersion') String get minimumVersion;
/// Create a copy of ManifestOS
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestOSCopyWith<ManifestOS> get copyWith => _$ManifestOSCopyWithImpl<ManifestOS>(this as ManifestOS, _$identity);

  /// Serializes this ManifestOS to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestOS'))
    ..add(DiagnosticsProperty('platform', platform))..add(DiagnosticsProperty('minimumVersion', minimumVersion));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestOS&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,platform,minimumVersion);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestOS(platform: $platform, minimumVersion: $minimumVersion)';
}


}

/// @nodoc
abstract mixin class $ManifestOSCopyWith<$Res>  {
  factory $ManifestOSCopyWith(ManifestOS value, $Res Function(ManifestOS) _then) = _$ManifestOSCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Platform') String platform,@JsonKey(name: 'MinimumVersion') String minimumVersion
});




}
/// @nodoc
class _$ManifestOSCopyWithImpl<$Res>
    implements $ManifestOSCopyWith<$Res> {
  _$ManifestOSCopyWithImpl(this._self, this._then);

  final ManifestOS _self;
  final $Res Function(ManifestOS) _then;

/// Create a copy of ManifestOS
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,Object? minimumVersion = null,}) {
  return _then(_self.copyWith(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestOS].
extension ManifestOSPatterns on ManifestOS {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestOS value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestOS() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestOS value)  $default,){
final _that = this;
switch (_that) {
case _ManifestOS():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestOS value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestOS() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Platform')  String platform, @JsonKey(name: 'MinimumVersion')  String minimumVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestOS() when $default != null:
return $default(_that.platform,_that.minimumVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Platform')  String platform, @JsonKey(name: 'MinimumVersion')  String minimumVersion)  $default,) {final _that = this;
switch (_that) {
case _ManifestOS():
return $default(_that.platform,_that.minimumVersion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Platform')  String platform, @JsonKey(name: 'MinimumVersion')  String minimumVersion)?  $default,) {final _that = this;
switch (_that) {
case _ManifestOS() when $default != null:
return $default(_that.platform,_that.minimumVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestOS with DiagnosticableTreeMixin implements ManifestOS {
  const _ManifestOS({@JsonKey(name: 'Platform') required this.platform, @JsonKey(name: 'MinimumVersion') required this.minimumVersion});
  factory _ManifestOS.fromJson(Map<String, dynamic> json) => _$ManifestOSFromJson(json);

@override@JsonKey(name: 'Platform') final  String platform;
@override@JsonKey(name: 'MinimumVersion') final  String minimumVersion;

/// Create a copy of ManifestOS
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestOSCopyWith<_ManifestOS> get copyWith => __$ManifestOSCopyWithImpl<_ManifestOS>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestOSToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestOS'))
    ..add(DiagnosticsProperty('platform', platform))..add(DiagnosticsProperty('minimumVersion', minimumVersion));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestOS&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,platform,minimumVersion);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestOS(platform: $platform, minimumVersion: $minimumVersion)';
}


}

/// @nodoc
abstract mixin class _$ManifestOSCopyWith<$Res> implements $ManifestOSCopyWith<$Res> {
  factory _$ManifestOSCopyWith(_ManifestOS value, $Res Function(_ManifestOS) _then) = __$ManifestOSCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Platform') String platform,@JsonKey(name: 'MinimumVersion') String minimumVersion
});




}
/// @nodoc
class __$ManifestOSCopyWithImpl<$Res>
    implements _$ManifestOSCopyWith<$Res> {
  __$ManifestOSCopyWithImpl(this._self, this._then);

  final _ManifestOS _self;
  final $Res Function(_ManifestOS) _then;

/// Create a copy of ManifestOS
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,Object? minimumVersion = null,}) {
  return _then(_ManifestOS(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ManifestProfile implements DiagnosticableTreeMixin {

@JsonKey(name: 'Name') String get name;@JsonKey(name: 'DeviceType') int get deviceType;@JsonKey(name: 'Readonly') bool get readonly;@JsonKey(name: 'DontAutoSwitchWhenInstalled') bool get dontAutoSwitchWhenInstalled;
/// Create a copy of ManifestProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestProfileCopyWith<ManifestProfile> get copyWith => _$ManifestProfileCopyWithImpl<ManifestProfile>(this as ManifestProfile, _$identity);

  /// Serializes this ManifestProfile to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestProfile'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('deviceType', deviceType))..add(DiagnosticsProperty('readonly', readonly))..add(DiagnosticsProperty('dontAutoSwitchWhenInstalled', dontAutoSwitchWhenInstalled));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestProfile&&(identical(other.name, name) || other.name == name)&&(identical(other.deviceType, deviceType) || other.deviceType == deviceType)&&(identical(other.readonly, readonly) || other.readonly == readonly)&&(identical(other.dontAutoSwitchWhenInstalled, dontAutoSwitchWhenInstalled) || other.dontAutoSwitchWhenInstalled == dontAutoSwitchWhenInstalled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,deviceType,readonly,dontAutoSwitchWhenInstalled);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestProfile(name: $name, deviceType: $deviceType, readonly: $readonly, dontAutoSwitchWhenInstalled: $dontAutoSwitchWhenInstalled)';
}


}

/// @nodoc
abstract mixin class $ManifestProfileCopyWith<$Res>  {
  factory $ManifestProfileCopyWith(ManifestProfile value, $Res Function(ManifestProfile) _then) = _$ManifestProfileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Name') String name,@JsonKey(name: 'DeviceType') int deviceType,@JsonKey(name: 'Readonly') bool readonly,@JsonKey(name: 'DontAutoSwitchWhenInstalled') bool dontAutoSwitchWhenInstalled
});




}
/// @nodoc
class _$ManifestProfileCopyWithImpl<$Res>
    implements $ManifestProfileCopyWith<$Res> {
  _$ManifestProfileCopyWithImpl(this._self, this._then);

  final ManifestProfile _self;
  final $Res Function(ManifestProfile) _then;

/// Create a copy of ManifestProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? deviceType = null,Object? readonly = null,Object? dontAutoSwitchWhenInstalled = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,deviceType: null == deviceType ? _self.deviceType : deviceType // ignore: cast_nullable_to_non_nullable
as int,readonly: null == readonly ? _self.readonly : readonly // ignore: cast_nullable_to_non_nullable
as bool,dontAutoSwitchWhenInstalled: null == dontAutoSwitchWhenInstalled ? _self.dontAutoSwitchWhenInstalled : dontAutoSwitchWhenInstalled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestProfile].
extension ManifestProfilePatterns on ManifestProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestProfile value)  $default,){
final _that = this;
switch (_that) {
case _ManifestProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Name')  String name, @JsonKey(name: 'DeviceType')  int deviceType, @JsonKey(name: 'Readonly')  bool readonly, @JsonKey(name: 'DontAutoSwitchWhenInstalled')  bool dontAutoSwitchWhenInstalled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestProfile() when $default != null:
return $default(_that.name,_that.deviceType,_that.readonly,_that.dontAutoSwitchWhenInstalled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Name')  String name, @JsonKey(name: 'DeviceType')  int deviceType, @JsonKey(name: 'Readonly')  bool readonly, @JsonKey(name: 'DontAutoSwitchWhenInstalled')  bool dontAutoSwitchWhenInstalled)  $default,) {final _that = this;
switch (_that) {
case _ManifestProfile():
return $default(_that.name,_that.deviceType,_that.readonly,_that.dontAutoSwitchWhenInstalled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Name')  String name, @JsonKey(name: 'DeviceType')  int deviceType, @JsonKey(name: 'Readonly')  bool readonly, @JsonKey(name: 'DontAutoSwitchWhenInstalled')  bool dontAutoSwitchWhenInstalled)?  $default,) {final _that = this;
switch (_that) {
case _ManifestProfile() when $default != null:
return $default(_that.name,_that.deviceType,_that.readonly,_that.dontAutoSwitchWhenInstalled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestProfile with DiagnosticableTreeMixin implements ManifestProfile {
  const _ManifestProfile({@JsonKey(name: 'Name') required this.name, @JsonKey(name: 'DeviceType') required this.deviceType, @JsonKey(name: 'Readonly') this.readonly = false, @JsonKey(name: 'DontAutoSwitchWhenInstalled') this.dontAutoSwitchWhenInstalled = false});
  factory _ManifestProfile.fromJson(Map<String, dynamic> json) => _$ManifestProfileFromJson(json);

@override@JsonKey(name: 'Name') final  String name;
@override@JsonKey(name: 'DeviceType') final  int deviceType;
@override@JsonKey(name: 'Readonly') final  bool readonly;
@override@JsonKey(name: 'DontAutoSwitchWhenInstalled') final  bool dontAutoSwitchWhenInstalled;

/// Create a copy of ManifestProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestProfileCopyWith<_ManifestProfile> get copyWith => __$ManifestProfileCopyWithImpl<_ManifestProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestProfileToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestProfile'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('deviceType', deviceType))..add(DiagnosticsProperty('readonly', readonly))..add(DiagnosticsProperty('dontAutoSwitchWhenInstalled', dontAutoSwitchWhenInstalled));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestProfile&&(identical(other.name, name) || other.name == name)&&(identical(other.deviceType, deviceType) || other.deviceType == deviceType)&&(identical(other.readonly, readonly) || other.readonly == readonly)&&(identical(other.dontAutoSwitchWhenInstalled, dontAutoSwitchWhenInstalled) || other.dontAutoSwitchWhenInstalled == dontAutoSwitchWhenInstalled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,deviceType,readonly,dontAutoSwitchWhenInstalled);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestProfile(name: $name, deviceType: $deviceType, readonly: $readonly, dontAutoSwitchWhenInstalled: $dontAutoSwitchWhenInstalled)';
}


}

/// @nodoc
abstract mixin class _$ManifestProfileCopyWith<$Res> implements $ManifestProfileCopyWith<$Res> {
  factory _$ManifestProfileCopyWith(_ManifestProfile value, $Res Function(_ManifestProfile) _then) = __$ManifestProfileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Name') String name,@JsonKey(name: 'DeviceType') int deviceType,@JsonKey(name: 'Readonly') bool readonly,@JsonKey(name: 'DontAutoSwitchWhenInstalled') bool dontAutoSwitchWhenInstalled
});




}
/// @nodoc
class __$ManifestProfileCopyWithImpl<$Res>
    implements _$ManifestProfileCopyWith<$Res> {
  __$ManifestProfileCopyWithImpl(this._self, this._then);

  final _ManifestProfile _self;
  final $Res Function(_ManifestProfile) _then;

/// Create a copy of ManifestProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? deviceType = null,Object? readonly = null,Object? dontAutoSwitchWhenInstalled = null,}) {
  return _then(_ManifestProfile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,deviceType: null == deviceType ? _self.deviceType : deviceType // ignore: cast_nullable_to_non_nullable
as int,readonly: null == readonly ? _self.readonly : readonly // ignore: cast_nullable_to_non_nullable
as bool,dontAutoSwitchWhenInstalled: null == dontAutoSwitchWhenInstalled ? _self.dontAutoSwitchWhenInstalled : dontAutoSwitchWhenInstalled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ManifestSoftware implements DiagnosticableTreeMixin {

@JsonKey(name: 'MinimumVersion') String? get minimumVersion;
/// Create a copy of ManifestSoftware
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestSoftwareCopyWith<ManifestSoftware> get copyWith => _$ManifestSoftwareCopyWithImpl<ManifestSoftware>(this as ManifestSoftware, _$identity);

  /// Serializes this ManifestSoftware to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestSoftware'))
    ..add(DiagnosticsProperty('minimumVersion', minimumVersion));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestSoftware&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minimumVersion);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestSoftware(minimumVersion: $minimumVersion)';
}


}

/// @nodoc
abstract mixin class $ManifestSoftwareCopyWith<$Res>  {
  factory $ManifestSoftwareCopyWith(ManifestSoftware value, $Res Function(ManifestSoftware) _then) = _$ManifestSoftwareCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MinimumVersion') String? minimumVersion
});




}
/// @nodoc
class _$ManifestSoftwareCopyWithImpl<$Res>
    implements $ManifestSoftwareCopyWith<$Res> {
  _$ManifestSoftwareCopyWithImpl(this._self, this._then);

  final ManifestSoftware _self;
  final $Res Function(ManifestSoftware) _then;

/// Create a copy of ManifestSoftware
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minimumVersion = freezed,}) {
  return _then(_self.copyWith(
minimumVersion: freezed == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestSoftware].
extension ManifestSoftwarePatterns on ManifestSoftware {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestSoftware value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestSoftware() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestSoftware value)  $default,){
final _that = this;
switch (_that) {
case _ManifestSoftware():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestSoftware value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestSoftware() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MinimumVersion')  String? minimumVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestSoftware() when $default != null:
return $default(_that.minimumVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MinimumVersion')  String? minimumVersion)  $default,) {final _that = this;
switch (_that) {
case _ManifestSoftware():
return $default(_that.minimumVersion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MinimumVersion')  String? minimumVersion)?  $default,) {final _that = this;
switch (_that) {
case _ManifestSoftware() when $default != null:
return $default(_that.minimumVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestSoftware with DiagnosticableTreeMixin implements ManifestSoftware {
  const _ManifestSoftware({@JsonKey(name: 'MinimumVersion') this.minimumVersion});
  factory _ManifestSoftware.fromJson(Map<String, dynamic> json) => _$ManifestSoftwareFromJson(json);

@override@JsonKey(name: 'MinimumVersion') final  String? minimumVersion;

/// Create a copy of ManifestSoftware
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestSoftwareCopyWith<_ManifestSoftware> get copyWith => __$ManifestSoftwareCopyWithImpl<_ManifestSoftware>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestSoftwareToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestSoftware'))
    ..add(DiagnosticsProperty('minimumVersion', minimumVersion));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestSoftware&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minimumVersion);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestSoftware(minimumVersion: $minimumVersion)';
}


}

/// @nodoc
abstract mixin class _$ManifestSoftwareCopyWith<$Res> implements $ManifestSoftwareCopyWith<$Res> {
  factory _$ManifestSoftwareCopyWith(_ManifestSoftware value, $Res Function(_ManifestSoftware) _then) = __$ManifestSoftwareCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MinimumVersion') String? minimumVersion
});




}
/// @nodoc
class __$ManifestSoftwareCopyWithImpl<$Res>
    implements _$ManifestSoftwareCopyWith<$Res> {
  __$ManifestSoftwareCopyWithImpl(this._self, this._then);

  final _ManifestSoftware _self;
  final $Res Function(_ManifestSoftware) _then;

/// Create a copy of ManifestSoftware
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minimumVersion = freezed,}) {
  return _then(_ManifestSoftware(
minimumVersion: freezed == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ManifestState implements DiagnosticableTreeMixin {

@JsonKey(name: 'Image') String get image;@JsonKey(name: 'MultiActionImage') String? get multiActionImage;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Title') String? get title;@JsonKey(name: 'ShowTitle') String? get showTitle;@JsonKey(name: 'TitleColor') String? get titleColor;@JsonKey(name: 'TitleAlignment') String? get titleAlignment;@JsonKey(name: 'FontFamily') String? get fontFamily;@JsonKey(name: 'FontStyle') String? get fontStyle;@JsonKey(name: 'FontSize') String? get fontSize;@JsonKey(name: 'FontUnderline') bool get fontUnderline;@JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? get builder;
/// Create a copy of ManifestState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestStateCopyWith<ManifestState> get copyWith => _$ManifestStateCopyWithImpl<ManifestState>(this as ManifestState, _$identity);

  /// Serializes this ManifestState to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestState'))
    ..add(DiagnosticsProperty('image', image))..add(DiagnosticsProperty('multiActionImage', multiActionImage))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('showTitle', showTitle))..add(DiagnosticsProperty('titleColor', titleColor))..add(DiagnosticsProperty('titleAlignment', titleAlignment))..add(DiagnosticsProperty('fontFamily', fontFamily))..add(DiagnosticsProperty('fontStyle', fontStyle))..add(DiagnosticsProperty('fontSize', fontSize))..add(DiagnosticsProperty('fontUnderline', fontUnderline))..add(DiagnosticsProperty('builder', builder));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManifestState&&(identical(other.image, image) || other.image == image)&&(identical(other.multiActionImage, multiActionImage) || other.multiActionImage == multiActionImage)&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.showTitle, showTitle) || other.showTitle == showTitle)&&(identical(other.titleColor, titleColor) || other.titleColor == titleColor)&&(identical(other.titleAlignment, titleAlignment) || other.titleAlignment == titleAlignment)&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&(identical(other.fontStyle, fontStyle) || other.fontStyle == fontStyle)&&(identical(other.fontSize, fontSize) || other.fontSize == fontSize)&&(identical(other.fontUnderline, fontUnderline) || other.fontUnderline == fontUnderline)&&(identical(other.builder, builder) || other.builder == builder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,image,multiActionImage,name,title,showTitle,titleColor,titleAlignment,fontFamily,fontStyle,fontSize,fontUnderline,builder);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestState(image: $image, multiActionImage: $multiActionImage, name: $name, title: $title, showTitle: $showTitle, titleColor: $titleColor, titleAlignment: $titleAlignment, fontFamily: $fontFamily, fontStyle: $fontStyle, fontSize: $fontSize, fontUnderline: $fontUnderline, builder: $builder)';
}


}

/// @nodoc
abstract mixin class $ManifestStateCopyWith<$Res>  {
  factory $ManifestStateCopyWith(ManifestState value, $Res Function(ManifestState) _then) = _$ManifestStateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Image') String image,@JsonKey(name: 'MultiActionImage') String? multiActionImage,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Title') String? title,@JsonKey(name: 'ShowTitle') String? showTitle,@JsonKey(name: 'TitleColor') String? titleColor,@JsonKey(name: 'TitleAlignment') String? titleAlignment,@JsonKey(name: 'FontFamily') String? fontFamily,@JsonKey(name: 'FontStyle') String? fontStyle,@JsonKey(name: 'FontSize') String? fontSize,@JsonKey(name: 'FontUnderline') bool fontUnderline,@JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? builder
});




}
/// @nodoc
class _$ManifestStateCopyWithImpl<$Res>
    implements $ManifestStateCopyWith<$Res> {
  _$ManifestStateCopyWithImpl(this._self, this._then);

  final ManifestState _self;
  final $Res Function(ManifestState) _then;

/// Create a copy of ManifestState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image = null,Object? multiActionImage = freezed,Object? name = freezed,Object? title = freezed,Object? showTitle = freezed,Object? titleColor = freezed,Object? titleAlignment = freezed,Object? fontFamily = freezed,Object? fontStyle = freezed,Object? fontSize = freezed,Object? fontUnderline = null,Object? builder = freezed,}) {
  return _then(_self.copyWith(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,multiActionImage: freezed == multiActionImage ? _self.multiActionImage : multiActionImage // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,showTitle: freezed == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
as String?,titleColor: freezed == titleColor ? _self.titleColor : titleColor // ignore: cast_nullable_to_non_nullable
as String?,titleAlignment: freezed == titleAlignment ? _self.titleAlignment : titleAlignment // ignore: cast_nullable_to_non_nullable
as String?,fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fontStyle: freezed == fontStyle ? _self.fontStyle : fontStyle // ignore: cast_nullable_to_non_nullable
as String?,fontSize: freezed == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as String?,fontUnderline: null == fontUnderline ? _self.fontUnderline : fontUnderline // ignore: cast_nullable_to_non_nullable
as bool,builder: freezed == builder ? _self.builder : builder // ignore: cast_nullable_to_non_nullable
as WidgetBuilder?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestState].
extension ManifestStatePatterns on ManifestState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestState value)  $default,){
final _that = this;
switch (_that) {
case _ManifestState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestState value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Image')  String image, @JsonKey(name: 'MultiActionImage')  String? multiActionImage, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Title')  String? title, @JsonKey(name: 'ShowTitle')  String? showTitle, @JsonKey(name: 'TitleColor')  String? titleColor, @JsonKey(name: 'TitleAlignment')  String? titleAlignment, @JsonKey(name: 'FontFamily')  String? fontFamily, @JsonKey(name: 'FontStyle')  String? fontStyle, @JsonKey(name: 'FontSize')  String? fontSize, @JsonKey(name: 'FontUnderline')  bool fontUnderline, @JsonKey(includeFromJson: false, includeToJson: false)  WidgetBuilder? builder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestState() when $default != null:
return $default(_that.image,_that.multiActionImage,_that.name,_that.title,_that.showTitle,_that.titleColor,_that.titleAlignment,_that.fontFamily,_that.fontStyle,_that.fontSize,_that.fontUnderline,_that.builder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Image')  String image, @JsonKey(name: 'MultiActionImage')  String? multiActionImage, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Title')  String? title, @JsonKey(name: 'ShowTitle')  String? showTitle, @JsonKey(name: 'TitleColor')  String? titleColor, @JsonKey(name: 'TitleAlignment')  String? titleAlignment, @JsonKey(name: 'FontFamily')  String? fontFamily, @JsonKey(name: 'FontStyle')  String? fontStyle, @JsonKey(name: 'FontSize')  String? fontSize, @JsonKey(name: 'FontUnderline')  bool fontUnderline, @JsonKey(includeFromJson: false, includeToJson: false)  WidgetBuilder? builder)  $default,) {final _that = this;
switch (_that) {
case _ManifestState():
return $default(_that.image,_that.multiActionImage,_that.name,_that.title,_that.showTitle,_that.titleColor,_that.titleAlignment,_that.fontFamily,_that.fontStyle,_that.fontSize,_that.fontUnderline,_that.builder);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Image')  String image, @JsonKey(name: 'MultiActionImage')  String? multiActionImage, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Title')  String? title, @JsonKey(name: 'ShowTitle')  String? showTitle, @JsonKey(name: 'TitleColor')  String? titleColor, @JsonKey(name: 'TitleAlignment')  String? titleAlignment, @JsonKey(name: 'FontFamily')  String? fontFamily, @JsonKey(name: 'FontStyle')  String? fontStyle, @JsonKey(name: 'FontSize')  String? fontSize, @JsonKey(name: 'FontUnderline')  bool fontUnderline, @JsonKey(includeFromJson: false, includeToJson: false)  WidgetBuilder? builder)?  $default,) {final _that = this;
switch (_that) {
case _ManifestState() when $default != null:
return $default(_that.image,_that.multiActionImage,_that.name,_that.title,_that.showTitle,_that.titleColor,_that.titleAlignment,_that.fontFamily,_that.fontStyle,_that.fontSize,_that.fontUnderline,_that.builder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestState with DiagnosticableTreeMixin implements ManifestState {
  const _ManifestState({@JsonKey(name: 'Image') required this.image, @JsonKey(name: 'MultiActionImage') this.multiActionImage, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Title') this.title, @JsonKey(name: 'ShowTitle') this.showTitle, @JsonKey(name: 'TitleColor') this.titleColor, @JsonKey(name: 'TitleAlignment') this.titleAlignment, @JsonKey(name: 'FontFamily') this.fontFamily, @JsonKey(name: 'FontStyle') this.fontStyle, @JsonKey(name: 'FontSize') this.fontSize, @JsonKey(name: 'FontUnderline') this.fontUnderline = false, @JsonKey(includeFromJson: false, includeToJson: false) this.builder});
  factory _ManifestState.fromJson(Map<String, dynamic> json) => _$ManifestStateFromJson(json);

@override@JsonKey(name: 'Image') final  String image;
@override@JsonKey(name: 'MultiActionImage') final  String? multiActionImage;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Title') final  String? title;
@override@JsonKey(name: 'ShowTitle') final  String? showTitle;
@override@JsonKey(name: 'TitleColor') final  String? titleColor;
@override@JsonKey(name: 'TitleAlignment') final  String? titleAlignment;
@override@JsonKey(name: 'FontFamily') final  String? fontFamily;
@override@JsonKey(name: 'FontStyle') final  String? fontStyle;
@override@JsonKey(name: 'FontSize') final  String? fontSize;
@override@JsonKey(name: 'FontUnderline') final  bool fontUnderline;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  WidgetBuilder? builder;

/// Create a copy of ManifestState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestStateCopyWith<_ManifestState> get copyWith => __$ManifestStateCopyWithImpl<_ManifestState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestStateToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ManifestState'))
    ..add(DiagnosticsProperty('image', image))..add(DiagnosticsProperty('multiActionImage', multiActionImage))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('showTitle', showTitle))..add(DiagnosticsProperty('titleColor', titleColor))..add(DiagnosticsProperty('titleAlignment', titleAlignment))..add(DiagnosticsProperty('fontFamily', fontFamily))..add(DiagnosticsProperty('fontStyle', fontStyle))..add(DiagnosticsProperty('fontSize', fontSize))..add(DiagnosticsProperty('fontUnderline', fontUnderline))..add(DiagnosticsProperty('builder', builder));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManifestState&&(identical(other.image, image) || other.image == image)&&(identical(other.multiActionImage, multiActionImage) || other.multiActionImage == multiActionImage)&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.showTitle, showTitle) || other.showTitle == showTitle)&&(identical(other.titleColor, titleColor) || other.titleColor == titleColor)&&(identical(other.titleAlignment, titleAlignment) || other.titleAlignment == titleAlignment)&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&(identical(other.fontStyle, fontStyle) || other.fontStyle == fontStyle)&&(identical(other.fontSize, fontSize) || other.fontSize == fontSize)&&(identical(other.fontUnderline, fontUnderline) || other.fontUnderline == fontUnderline)&&(identical(other.builder, builder) || other.builder == builder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,image,multiActionImage,name,title,showTitle,titleColor,titleAlignment,fontFamily,fontStyle,fontSize,fontUnderline,builder);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ManifestState(image: $image, multiActionImage: $multiActionImage, name: $name, title: $title, showTitle: $showTitle, titleColor: $titleColor, titleAlignment: $titleAlignment, fontFamily: $fontFamily, fontStyle: $fontStyle, fontSize: $fontSize, fontUnderline: $fontUnderline, builder: $builder)';
}


}

/// @nodoc
abstract mixin class _$ManifestStateCopyWith<$Res> implements $ManifestStateCopyWith<$Res> {
  factory _$ManifestStateCopyWith(_ManifestState value, $Res Function(_ManifestState) _then) = __$ManifestStateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Image') String image,@JsonKey(name: 'MultiActionImage') String? multiActionImage,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Title') String? title,@JsonKey(name: 'ShowTitle') String? showTitle,@JsonKey(name: 'TitleColor') String? titleColor,@JsonKey(name: 'TitleAlignment') String? titleAlignment,@JsonKey(name: 'FontFamily') String? fontFamily,@JsonKey(name: 'FontStyle') String? fontStyle,@JsonKey(name: 'FontSize') String? fontSize,@JsonKey(name: 'FontUnderline') bool fontUnderline,@JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? builder
});




}
/// @nodoc
class __$ManifestStateCopyWithImpl<$Res>
    implements _$ManifestStateCopyWith<$Res> {
  __$ManifestStateCopyWithImpl(this._self, this._then);

  final _ManifestState _self;
  final $Res Function(_ManifestState) _then;

/// Create a copy of ManifestState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image = null,Object? multiActionImage = freezed,Object? name = freezed,Object? title = freezed,Object? showTitle = freezed,Object? titleColor = freezed,Object? titleAlignment = freezed,Object? fontFamily = freezed,Object? fontStyle = freezed,Object? fontSize = freezed,Object? fontUnderline = null,Object? builder = freezed,}) {
  return _then(_ManifestState(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,multiActionImage: freezed == multiActionImage ? _self.multiActionImage : multiActionImage // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,showTitle: freezed == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
as String?,titleColor: freezed == titleColor ? _self.titleColor : titleColor // ignore: cast_nullable_to_non_nullable
as String?,titleAlignment: freezed == titleAlignment ? _self.titleAlignment : titleAlignment // ignore: cast_nullable_to_non_nullable
as String?,fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fontStyle: freezed == fontStyle ? _self.fontStyle : fontStyle // ignore: cast_nullable_to_non_nullable
as String?,fontSize: freezed == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as String?,fontUnderline: null == fontUnderline ? _self.fontUnderline : fontUnderline // ignore: cast_nullable_to_non_nullable
as bool,builder: freezed == builder ? _self.builder : builder // ignore: cast_nullable_to_non_nullable
as WidgetBuilder?,
  ));
}


}

// dart format on

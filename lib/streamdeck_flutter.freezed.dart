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
mixin _$PluginSetup {

 int get port; String get uuid; String get registerEvent; Map<String, dynamic> get info;
/// Create a copy of PluginSetup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PluginSetupCopyWith<PluginSetup> get copyWith => _$PluginSetupCopyWithImpl<PluginSetup>(this as PluginSetup, _$identity);

  /// Serializes this PluginSetup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PluginSetup&&(identical(other.port, port) || other.port == port)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent)&&const DeepCollectionEquality().equals(other.info, info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,port,uuid,registerEvent,const DeepCollectionEquality().hash(info));

@override
String toString() {
  return 'PluginSetup(port: $port, uuid: $uuid, registerEvent: $registerEvent, info: $info)';
}


}

/// @nodoc
abstract mixin class $PluginSetupCopyWith<$Res>  {
  factory $PluginSetupCopyWith(PluginSetup value, $Res Function(PluginSetup) _then) = _$PluginSetupCopyWithImpl;
@useResult
$Res call({
 int port, String uuid, String registerEvent, Map<String, dynamic> info
});




}
/// @nodoc
class _$PluginSetupCopyWithImpl<$Res>
    implements $PluginSetupCopyWith<$Res> {
  _$PluginSetupCopyWithImpl(this._self, this._then);

  final PluginSetup _self;
  final $Res Function(PluginSetup) _then;

/// Create a copy of PluginSetup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? port = null,Object? uuid = null,Object? registerEvent = null,Object? info = null,}) {
  return _then(_self.copyWith(
port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,registerEvent: null == registerEvent ? _self.registerEvent : registerEvent // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [PluginSetup].
extension PluginSetupPatterns on PluginSetup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PluginSetup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PluginSetup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PluginSetup value)  $default,){
final _that = this;
switch (_that) {
case _PluginSetup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PluginSetup value)?  $default,){
final _that = this;
switch (_that) {
case _PluginSetup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int port,  String uuid,  String registerEvent,  Map<String, dynamic> info)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PluginSetup() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int port,  String uuid,  String registerEvent,  Map<String, dynamic> info)  $default,) {final _that = this;
switch (_that) {
case _PluginSetup():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int port,  String uuid,  String registerEvent,  Map<String, dynamic> info)?  $default,) {final _that = this;
switch (_that) {
case _PluginSetup() when $default != null:
return $default(_that.port,_that.uuid,_that.registerEvent,_that.info);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PluginSetup implements PluginSetup {
  const _PluginSetup({required this.port, required this.uuid, required this.registerEvent, required final  Map<String, dynamic> info}): _info = info;
  factory _PluginSetup.fromJson(Map<String, dynamic> json) => _$PluginSetupFromJson(json);

@override final  int port;
@override final  String uuid;
@override final  String registerEvent;
 final  Map<String, dynamic> _info;
@override Map<String, dynamic> get info {
  if (_info is EqualUnmodifiableMapView) return _info;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_info);
}


/// Create a copy of PluginSetup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PluginSetupCopyWith<_PluginSetup> get copyWith => __$PluginSetupCopyWithImpl<_PluginSetup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PluginSetupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PluginSetup&&(identical(other.port, port) || other.port == port)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent)&&const DeepCollectionEquality().equals(other._info, _info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,port,uuid,registerEvent,const DeepCollectionEquality().hash(_info));

@override
String toString() {
  return 'PluginSetup(port: $port, uuid: $uuid, registerEvent: $registerEvent, info: $info)';
}


}

/// @nodoc
abstract mixin class _$PluginSetupCopyWith<$Res> implements $PluginSetupCopyWith<$Res> {
  factory _$PluginSetupCopyWith(_PluginSetup value, $Res Function(_PluginSetup) _then) = __$PluginSetupCopyWithImpl;
@override @useResult
$Res call({
 int port, String uuid, String registerEvent, Map<String, dynamic> info
});




}
/// @nodoc
class __$PluginSetupCopyWithImpl<$Res>
    implements _$PluginSetupCopyWith<$Res> {
  __$PluginSetupCopyWithImpl(this._self, this._then);

  final _PluginSetup _self;
  final $Res Function(_PluginSetup) _then;

/// Create a copy of PluginSetup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? port = null,Object? uuid = null,Object? registerEvent = null,Object? info = null,}) {
  return _then(_PluginSetup(
port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,registerEvent: null == registerEvent ? _self.registerEvent : registerEvent // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self._info : info // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$ActionFrame {

 ActionInfo get context; GlobalKey get boundary; int get hash; bool get dirty; bool get animating; List<int> get bytes;
/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionFrameCopyWith<ActionFrame> get copyWith => _$ActionFrameCopyWithImpl<ActionFrame>(this as ActionFrame, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionFrame&&(identical(other.context, context) || other.context == context)&&(identical(other.boundary, boundary) || other.boundary == boundary)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.animating, animating) || other.animating == animating)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,context,boundary,hash,dirty,animating,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'ActionFrame(context: $context, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $ActionFrameCopyWith<$Res>  {
  factory $ActionFrameCopyWith(ActionFrame value, $Res Function(ActionFrame) _then) = _$ActionFrameCopyWithImpl;
@useResult
$Res call({
 ActionInfo context, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
});


$ActionInfoCopyWith<$Res> get context;

}
/// @nodoc
class _$ActionFrameCopyWithImpl<$Res>
    implements $ActionFrameCopyWith<$Res> {
  _$ActionFrameCopyWithImpl(this._self, this._then);

  final ActionFrame _self;
  final $Res Function(ActionFrame) _then;

/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? context = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_self.copyWith(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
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
$ActionInfoCopyWith<$Res> get context {
  
  return $ActionInfoCopyWith<$Res>(_self.context, (value) {
    return _then(_self.copyWith(context: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ActionInfo context,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionFrame() when $default != null:
return $default(_that.context,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ActionInfo context,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)  $default,) {final _that = this;
switch (_that) {
case _ActionFrame():
return $default(_that.context,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ActionInfo context,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)?  $default,) {final _that = this;
switch (_that) {
case _ActionFrame() when $default != null:
return $default(_that.context,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _ActionFrame implements ActionFrame {
  const _ActionFrame({required this.context, required this.boundary, this.hash = -1, this.dirty = true, this.animating = false, final  List<int> bytes = const []}): _bytes = bytes;
  

@override final  ActionInfo context;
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
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionFrame&&(identical(other.context, context) || other.context == context)&&(identical(other.boundary, boundary) || other.boundary == boundary)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.animating, animating) || other.animating == animating)&&const DeepCollectionEquality().equals(other._bytes, _bytes));
}


@override
int get hashCode => Object.hash(runtimeType,context,boundary,hash,dirty,animating,const DeepCollectionEquality().hash(_bytes));

@override
String toString() {
  return 'ActionFrame(context: $context, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$ActionFrameCopyWith<$Res> implements $ActionFrameCopyWith<$Res> {
  factory _$ActionFrameCopyWith(_ActionFrame value, $Res Function(_ActionFrame) _then) = __$ActionFrameCopyWithImpl;
@override @useResult
$Res call({
 ActionInfo context, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
});


@override $ActionInfoCopyWith<$Res> get context;

}
/// @nodoc
class __$ActionFrameCopyWithImpl<$Res>
    implements _$ActionFrameCopyWith<$Res> {
  __$ActionFrameCopyWithImpl(this._self, this._then);

  final _ActionFrame _self;
  final $Res Function(_ActionFrame) _then;

/// Create a copy of ActionFrame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? context = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_ActionFrame(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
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
$ActionInfoCopyWith<$Res> get context {
  
  return $ActionInfoCopyWith<$Res>(_self.context, (value) {
    return _then(_self.copyWith(context: value));
  });
}
}

/// @nodoc
mixin _$FrameTiming {

 int get capture; int get hash; int get png;
/// Create a copy of FrameTiming
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrameTimingCopyWith<FrameTiming> get copyWith => _$FrameTimingCopyWithImpl<FrameTiming>(this as FrameTiming, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrameTiming&&(identical(other.capture, capture) || other.capture == capture)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.png, png) || other.png == png));
}


@override
int get hashCode => Object.hash(runtimeType,capture,hash,png);

@override
String toString() {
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


class _FrameTiming extends FrameTiming {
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
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrameTiming&&(identical(other.capture, capture) || other.capture == capture)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.png, png) || other.png == png));
}


@override
int get hashCode => Object.hash(runtimeType,capture,hash,png);

@override
String toString() {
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
mixin _$ActionInfo {

 String get action; String get context; String get device;//
@_contextPayloadConverter ContextPayload get payload;//
 ActionType get type;//
 Map<String, Object?> get settings;
/// Create a copy of ActionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionInfoCopyWith<ActionInfo> get copyWith => _$ActionInfoCopyWithImpl<ActionInfo>(this as ActionInfo, _$identity);

  /// Serializes this ActionInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionInfo&&(identical(other.action, action) || other.action == action)&&(identical(other.context, context) || other.context == context)&&(identical(other.device, device) || other.device == device)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.settings, settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,context,device,payload,type,const DeepCollectionEquality().hash(settings));

@override
String toString() {
  return 'ActionInfo(action: $action, context: $context, device: $device, payload: $payload, type: $type, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $ActionInfoCopyWith<$Res>  {
  factory $ActionInfoCopyWith(ActionInfo value, $Res Function(ActionInfo) _then) = _$ActionInfoCopyWithImpl;
@useResult
$Res call({
 String action, String context, String device,@_contextPayloadConverter ContextPayload payload, ActionType type, Map<String, Object?> settings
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
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? context = null,Object? device = null,Object? payload = null,Object? type = null,Object? settings = null,}) {
  return _then(_self.copyWith(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ContextPayload,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ActionType,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action,  String context,  String device, @_contextPayloadConverter  ContextPayload payload,  ActionType type,  Map<String, Object?> settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionInfo() when $default != null:
return $default(_that.action,_that.context,_that.device,_that.payload,_that.type,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action,  String context,  String device, @_contextPayloadConverter  ContextPayload payload,  ActionType type,  Map<String, Object?> settings)  $default,) {final _that = this;
switch (_that) {
case _ActionInfo():
return $default(_that.action,_that.context,_that.device,_that.payload,_that.type,_that.settings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action,  String context,  String device, @_contextPayloadConverter  ContextPayload payload,  ActionType type,  Map<String, Object?> settings)?  $default,) {final _that = this;
switch (_that) {
case _ActionInfo() when $default != null:
return $default(_that.action,_that.context,_that.device,_that.payload,_that.type,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionInfo implements ActionInfo {
  const _ActionInfo({required this.action, required this.context, required this.device, @_contextPayloadConverter required this.payload, required this.type, final  Map<String, Object?> settings = const {}}): _settings = settings;
  factory _ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

@override final  String action;
@override final  String context;
@override final  String device;
//
@override@_contextPayloadConverter final  ContextPayload payload;
//
@override final  ActionType type;
//
 final  Map<String, Object?> _settings;
//
@override@JsonKey() Map<String, Object?> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}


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
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionInfo&&(identical(other.action, action) || other.action == action)&&(identical(other.context, context) || other.context == context)&&(identical(other.device, device) || other.device == device)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._settings, _settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,context,device,payload,type,const DeepCollectionEquality().hash(_settings));

@override
String toString() {
  return 'ActionInfo(action: $action, context: $context, device: $device, payload: $payload, type: $type, settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$ActionInfoCopyWith<$Res> implements $ActionInfoCopyWith<$Res> {
  factory _$ActionInfoCopyWith(_ActionInfo value, $Res Function(_ActionInfo) _then) = __$ActionInfoCopyWithImpl;
@override @useResult
$Res call({
 String action, String context, String device,@_contextPayloadConverter ContextPayload payload, ActionType type, Map<String, Object?> settings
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
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? context = null,Object? device = null,Object? payload = null,Object? type = null,Object? settings = null,}) {
  return _then(_ActionInfo(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ContextPayload,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ActionType,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}

// dart format on

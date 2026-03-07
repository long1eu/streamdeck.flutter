// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
ActionContext _$ActionContextFromJson(
  Map<String, dynamic> json
) {
        switch (json['event']) {
                  case 'willAppear':
          return ActionContextWillAppear.fromJson(
            json
          );
                case 'didReceiveSettings':
          return ActionContextDidReceiveSettings.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'event',
  'ActionContext',
  'Invalid union type "${json['event']}"!'
);
        }
      
}

/// @nodoc
mixin _$ActionContext {

 String get action; String get context; String get device; String get event; ActionPayload get payload;
/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionContextCopyWith<ActionContext> get copyWith => _$ActionContextCopyWithImpl<ActionContext>(this as ActionContext, _$identity);

  /// Serializes this ActionContext to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ActionContext(action: $action, context: $context, device: $device, event: $event, payload: $payload)';
}


}

/// @nodoc
abstract mixin class $ActionContextCopyWith<$Res>  {
  factory $ActionContextCopyWith(ActionContext value, $Res Function(ActionContext) _then) = _$ActionContextCopyWithImpl;
@useResult
$Res call({
 String action, String context, String device, String event, ActionPayload payload
});


$ActionPayloadCopyWith<$Res> get payload;

}
/// @nodoc
class _$ActionContextCopyWithImpl<$Res>
    implements $ActionContextCopyWith<$Res> {
  _$ActionContextCopyWithImpl(this._self, this._then);

  final ActionContext _self;
  final $Res Function(ActionContext) _then;

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? context = null,Object? device = null,Object? event = null,Object? payload = null,}) {
  return _then(_self.copyWith(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ActionPayload,
  ));
}
/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionPayloadCopyWith<$Res> get payload {
  
  return $ActionPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionContext].
extension ActionContextPatterns on ActionContext {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ActionContextWillAppear value)?  willAppear,TResult Function( ActionContextDidReceiveSettings value)?  didReceiveSettings,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ActionContextWillAppear() when willAppear != null:
return willAppear(_that);case ActionContextDidReceiveSettings() when didReceiveSettings != null:
return didReceiveSettings(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ActionContextWillAppear value)  willAppear,required TResult Function( ActionContextDidReceiveSettings value)  didReceiveSettings,}){
final _that = this;
switch (_that) {
case ActionContextWillAppear():
return willAppear(_that);case ActionContextDidReceiveSettings():
return didReceiveSettings(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ActionContextWillAppear value)?  willAppear,TResult? Function( ActionContextDidReceiveSettings value)?  didReceiveSettings,}){
final _that = this;
switch (_that) {
case ActionContextWillAppear() when willAppear != null:
return willAppear(_that);case ActionContextDidReceiveSettings() when didReceiveSettings != null:
return didReceiveSettings(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String action,  String context,  String device,  String event,  ActionPayload payload)?  willAppear,TResult Function( String? id,  String action,  String context,  String device,  String event,  ActionPayload payload)?  didReceiveSettings,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ActionContextWillAppear() when willAppear != null:
return willAppear(_that.action,_that.context,_that.device,_that.event,_that.payload);case ActionContextDidReceiveSettings() when didReceiveSettings != null:
return didReceiveSettings(_that.id,_that.action,_that.context,_that.device,_that.event,_that.payload);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String action,  String context,  String device,  String event,  ActionPayload payload)  willAppear,required TResult Function( String? id,  String action,  String context,  String device,  String event,  ActionPayload payload)  didReceiveSettings,}) {final _that = this;
switch (_that) {
case ActionContextWillAppear():
return willAppear(_that.action,_that.context,_that.device,_that.event,_that.payload);case ActionContextDidReceiveSettings():
return didReceiveSettings(_that.id,_that.action,_that.context,_that.device,_that.event,_that.payload);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String action,  String context,  String device,  String event,  ActionPayload payload)?  willAppear,TResult? Function( String? id,  String action,  String context,  String device,  String event,  ActionPayload payload)?  didReceiveSettings,}) {final _that = this;
switch (_that) {
case ActionContextWillAppear() when willAppear != null:
return willAppear(_that.action,_that.context,_that.device,_that.event,_that.payload);case ActionContextDidReceiveSettings() when didReceiveSettings != null:
return didReceiveSettings(_that.id,_that.action,_that.context,_that.device,_that.event,_that.payload);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ActionContextWillAppear implements ActionContext {
  const ActionContextWillAppear({required this.action, required this.context, required this.device, required this.event, required this.payload});
  factory ActionContextWillAppear.fromJson(Map<String, dynamic> json) => _$ActionContextWillAppearFromJson(json);

@override final  String action;
@override final  String context;
@override final  String device;
@override final  String event;
@override final  ActionPayload payload;

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionContextWillAppearCopyWith<ActionContextWillAppear> get copyWith => _$ActionContextWillAppearCopyWithImpl<ActionContextWillAppear>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionContextWillAppearToJson(this, );
}



@override
String toString() {
  return 'ActionContext.willAppear(action: $action, context: $context, device: $device, event: $event, payload: $payload)';
}


}

/// @nodoc
abstract mixin class $ActionContextWillAppearCopyWith<$Res> implements $ActionContextCopyWith<$Res> {
  factory $ActionContextWillAppearCopyWith(ActionContextWillAppear value, $Res Function(ActionContextWillAppear) _then) = _$ActionContextWillAppearCopyWithImpl;
@override @useResult
$Res call({
 String action, String context, String device, String event, ActionPayload payload
});


@override $ActionPayloadCopyWith<$Res> get payload;

}
/// @nodoc
class _$ActionContextWillAppearCopyWithImpl<$Res>
    implements $ActionContextWillAppearCopyWith<$Res> {
  _$ActionContextWillAppearCopyWithImpl(this._self, this._then);

  final ActionContextWillAppear _self;
  final $Res Function(ActionContextWillAppear) _then;

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? context = null,Object? device = null,Object? event = null,Object? payload = null,}) {
  return _then(ActionContextWillAppear(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ActionPayload,
  ));
}

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionPayloadCopyWith<$Res> get payload {
  
  return $ActionPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class ActionContextDidReceiveSettings implements ActionContext {
  const ActionContextDidReceiveSettings({this.id, required this.action, required this.context, required this.device, required this.event, required this.payload});
  factory ActionContextDidReceiveSettings.fromJson(Map<String, dynamic> json) => _$ActionContextDidReceiveSettingsFromJson(json);

 final  String? id;
@override final  String action;
@override final  String context;
@override final  String device;
@override final  String event;
@override final  ActionPayload payload;

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionContextDidReceiveSettingsCopyWith<ActionContextDidReceiveSettings> get copyWith => _$ActionContextDidReceiveSettingsCopyWithImpl<ActionContextDidReceiveSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionContextDidReceiveSettingsToJson(this, );
}



@override
String toString() {
  return 'ActionContext.didReceiveSettings(id: $id, action: $action, context: $context, device: $device, event: $event, payload: $payload)';
}


}

/// @nodoc
abstract mixin class $ActionContextDidReceiveSettingsCopyWith<$Res> implements $ActionContextCopyWith<$Res> {
  factory $ActionContextDidReceiveSettingsCopyWith(ActionContextDidReceiveSettings value, $Res Function(ActionContextDidReceiveSettings) _then) = _$ActionContextDidReceiveSettingsCopyWithImpl;
@override @useResult
$Res call({
 String? id, String action, String context, String device, String event, ActionPayload payload
});


@override $ActionPayloadCopyWith<$Res> get payload;

}
/// @nodoc
class _$ActionContextDidReceiveSettingsCopyWithImpl<$Res>
    implements $ActionContextDidReceiveSettingsCopyWith<$Res> {
  _$ActionContextDidReceiveSettingsCopyWithImpl(this._self, this._then);

  final ActionContextDidReceiveSettings _self;
  final $Res Function(ActionContextDidReceiveSettings) _then;

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? action = null,Object? context = null,Object? device = null,Object? event = null,Object? payload = null,}) {
  return _then(ActionContextDidReceiveSettings(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ActionPayload,
  ));
}

/// Create a copy of ActionContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionPayloadCopyWith<$Res> get payload {
  
  return $ActionPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}
}


/// @nodoc
mixin _$ActionPayload {

@JsonKey(name: 'controller') ActionType get type; ActionCoordinates get coordinates; bool get isInMultiAction; Map<String, String> get resources; Map<String, dynamic> get settings; int? get state;
/// Create a copy of ActionPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionPayloadCopyWith<ActionPayload> get copyWith => _$ActionPayloadCopyWithImpl<ActionPayload>(this as ActionPayload, _$identity);

  /// Serializes this ActionPayload to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ActionPayload(type: $type, coordinates: $coordinates, isInMultiAction: $isInMultiAction, resources: $resources, settings: $settings, state: $state)';
}


}

/// @nodoc
abstract mixin class $ActionPayloadCopyWith<$Res>  {
  factory $ActionPayloadCopyWith(ActionPayload value, $Res Function(ActionPayload) _then) = _$ActionPayloadCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'controller') ActionType type, ActionCoordinates coordinates, bool isInMultiAction, Map<String, String> resources, Map<String, dynamic> settings, int? state
});


$ActionCoordinatesCopyWith<$Res> get coordinates;

}
/// @nodoc
class _$ActionPayloadCopyWithImpl<$Res>
    implements $ActionPayloadCopyWith<$Res> {
  _$ActionPayloadCopyWithImpl(this._self, this._then);

  final ActionPayload _self;
  final $Res Function(ActionPayload) _then;

/// Create a copy of ActionPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? coordinates = null,Object? isInMultiAction = null,Object? resources = null,Object? settings = null,Object? state = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ActionType,coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as ActionCoordinates,isInMultiAction: null == isInMultiAction ? _self.isInMultiAction : isInMultiAction // ignore: cast_nullable_to_non_nullable
as bool,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ActionPayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionCoordinatesCopyWith<$Res> get coordinates {
  
  return $ActionCoordinatesCopyWith<$Res>(_self.coordinates, (value) {
    return _then(_self.copyWith(coordinates: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionPayload].
extension ActionPayloadPatterns on ActionPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionPayload value)  $default,){
final _that = this;
switch (_that) {
case _ActionPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionPayload value)?  $default,){
final _that = this;
switch (_that) {
case _ActionPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'controller')  ActionType type,  ActionCoordinates coordinates,  bool isInMultiAction,  Map<String, String> resources,  Map<String, dynamic> settings,  int? state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionPayload() when $default != null:
return $default(_that.type,_that.coordinates,_that.isInMultiAction,_that.resources,_that.settings,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'controller')  ActionType type,  ActionCoordinates coordinates,  bool isInMultiAction,  Map<String, String> resources,  Map<String, dynamic> settings,  int? state)  $default,) {final _that = this;
switch (_that) {
case _ActionPayload():
return $default(_that.type,_that.coordinates,_that.isInMultiAction,_that.resources,_that.settings,_that.state);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'controller')  ActionType type,  ActionCoordinates coordinates,  bool isInMultiAction,  Map<String, String> resources,  Map<String, dynamic> settings,  int? state)?  $default,) {final _that = this;
switch (_that) {
case _ActionPayload() when $default != null:
return $default(_that.type,_that.coordinates,_that.isInMultiAction,_that.resources,_that.settings,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionPayload implements ActionPayload {
  const _ActionPayload({@JsonKey(name: 'controller') this.type = ActionType.keypad, this.coordinates = const ActionCoordinates(), this.isInMultiAction = false, final  Map<String, String> resources = const <String, String>{}, final  Map<String, dynamic> settings = const <String, dynamic>{}, this.state}): _resources = resources,_settings = settings;
  factory _ActionPayload.fromJson(Map<String, dynamic> json) => _$ActionPayloadFromJson(json);

@override@JsonKey(name: 'controller') final  ActionType type;
@override@JsonKey() final  ActionCoordinates coordinates;
@override@JsonKey() final  bool isInMultiAction;
 final  Map<String, String> _resources;
@override@JsonKey() Map<String, String> get resources {
  if (_resources is EqualUnmodifiableMapView) return _resources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_resources);
}

 final  Map<String, dynamic> _settings;
@override@JsonKey() Map<String, dynamic> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}

@override final  int? state;

/// Create a copy of ActionPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionPayloadCopyWith<_ActionPayload> get copyWith => __$ActionPayloadCopyWithImpl<_ActionPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionPayloadToJson(this, );
}



@override
String toString() {
  return 'ActionPayload(type: $type, coordinates: $coordinates, isInMultiAction: $isInMultiAction, resources: $resources, settings: $settings, state: $state)';
}


}

/// @nodoc
abstract mixin class _$ActionPayloadCopyWith<$Res> implements $ActionPayloadCopyWith<$Res> {
  factory _$ActionPayloadCopyWith(_ActionPayload value, $Res Function(_ActionPayload) _then) = __$ActionPayloadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'controller') ActionType type, ActionCoordinates coordinates, bool isInMultiAction, Map<String, String> resources, Map<String, dynamic> settings, int? state
});


@override $ActionCoordinatesCopyWith<$Res> get coordinates;

}
/// @nodoc
class __$ActionPayloadCopyWithImpl<$Res>
    implements _$ActionPayloadCopyWith<$Res> {
  __$ActionPayloadCopyWithImpl(this._self, this._then);

  final _ActionPayload _self;
  final $Res Function(_ActionPayload) _then;

/// Create a copy of ActionPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? coordinates = null,Object? isInMultiAction = null,Object? resources = null,Object? settings = null,Object? state = freezed,}) {
  return _then(_ActionPayload(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ActionType,coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as ActionCoordinates,isInMultiAction: null == isInMultiAction ? _self.isInMultiAction : isInMultiAction // ignore: cast_nullable_to_non_nullable
as bool,resources: null == resources ? _self._resources : resources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ActionPayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionCoordinatesCopyWith<$Res> get coordinates {
  
  return $ActionCoordinatesCopyWith<$Res>(_self.coordinates, (value) {
    return _then(_self.copyWith(coordinates: value));
  });
}
}


/// @nodoc
mixin _$ActionCoordinates {

 int get column; int get row;
/// Create a copy of ActionCoordinates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionCoordinatesCopyWith<ActionCoordinates> get copyWith => _$ActionCoordinatesCopyWithImpl<ActionCoordinates>(this as ActionCoordinates, _$identity);

  /// Serializes this ActionCoordinates to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ActionCoordinates(column: $column, row: $row)';
}


}

/// @nodoc
abstract mixin class $ActionCoordinatesCopyWith<$Res>  {
  factory $ActionCoordinatesCopyWith(ActionCoordinates value, $Res Function(ActionCoordinates) _then) = _$ActionCoordinatesCopyWithImpl;
@useResult
$Res call({
 int column, int row
});




}
/// @nodoc
class _$ActionCoordinatesCopyWithImpl<$Res>
    implements $ActionCoordinatesCopyWith<$Res> {
  _$ActionCoordinatesCopyWithImpl(this._self, this._then);

  final ActionCoordinates _self;
  final $Res Function(ActionCoordinates) _then;

/// Create a copy of ActionCoordinates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? column = null,Object? row = null,}) {
  return _then(_self.copyWith(
column: null == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as int,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionCoordinates].
extension ActionCoordinatesPatterns on ActionCoordinates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionCoordinates value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionCoordinates() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionCoordinates value)  $default,){
final _that = this;
switch (_that) {
case _ActionCoordinates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionCoordinates value)?  $default,){
final _that = this;
switch (_that) {
case _ActionCoordinates() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int column,  int row)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionCoordinates() when $default != null:
return $default(_that.column,_that.row);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int column,  int row)  $default,) {final _that = this;
switch (_that) {
case _ActionCoordinates():
return $default(_that.column,_that.row);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int column,  int row)?  $default,) {final _that = this;
switch (_that) {
case _ActionCoordinates() when $default != null:
return $default(_that.column,_that.row);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionCoordinates implements ActionCoordinates {
  const _ActionCoordinates({this.column = 0, this.row = 0});
  factory _ActionCoordinates.fromJson(Map<String, dynamic> json) => _$ActionCoordinatesFromJson(json);

@override@JsonKey() final  int column;
@override@JsonKey() final  int row;

/// Create a copy of ActionCoordinates
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionCoordinatesCopyWith<_ActionCoordinates> get copyWith => __$ActionCoordinatesCopyWithImpl<_ActionCoordinates>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionCoordinatesToJson(this, );
}



@override
String toString() {
  return 'ActionCoordinates(column: $column, row: $row)';
}


}

/// @nodoc
abstract mixin class _$ActionCoordinatesCopyWith<$Res> implements $ActionCoordinatesCopyWith<$Res> {
  factory _$ActionCoordinatesCopyWith(_ActionCoordinates value, $Res Function(_ActionCoordinates) _then) = __$ActionCoordinatesCopyWithImpl;
@override @useResult
$Res call({
 int column, int row
});




}
/// @nodoc
class __$ActionCoordinatesCopyWithImpl<$Res>
    implements _$ActionCoordinatesCopyWith<$Res> {
  __$ActionCoordinatesCopyWithImpl(this._self, this._then);

  final _ActionCoordinates _self;
  final $Res Function(_ActionCoordinates) _then;

/// Create a copy of ActionCoordinates
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? column = null,Object? row = null,}) {
  return _then(_ActionCoordinates(
column: null == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as int,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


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
mixin _$RasterTask {

 String get context; GlobalKey get boundary; int get hash; bool get dirty; bool get animating; List<int> get bytes;
/// Create a copy of RasterTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RasterTaskCopyWith<RasterTask> get copyWith => _$RasterTaskCopyWithImpl<RasterTask>(this as RasterTask, _$identity);





@override
String toString() {
  return 'RasterTask(context: $context, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $RasterTaskCopyWith<$Res>  {
  factory $RasterTaskCopyWith(RasterTask value, $Res Function(RasterTask) _then) = _$RasterTaskCopyWithImpl;
@useResult
$Res call({
 String context, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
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
@pragma('vm:prefer-inline') @override $Res call({Object? context = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_self.copyWith(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,boundary: null == boundary ? _self.boundary : boundary // ignore: cast_nullable_to_non_nullable
as GlobalKey,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String context,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RasterTask() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String context,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)  $default,) {final _that = this;
switch (_that) {
case _RasterTask():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String context,  GlobalKey boundary,  int hash,  bool dirty,  bool animating,  List<int> bytes)?  $default,) {final _that = this;
switch (_that) {
case _RasterTask() when $default != null:
return $default(_that.context,_that.boundary,_that.hash,_that.dirty,_that.animating,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _RasterTask implements RasterTask {
  const _RasterTask({required this.context, required this.boundary, this.hash = -1, this.dirty = true, this.animating = false, final  List<int> bytes = const []}): _bytes = bytes;
  

@override final  String context;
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


/// Create a copy of RasterTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RasterTaskCopyWith<_RasterTask> get copyWith => __$RasterTaskCopyWithImpl<_RasterTask>(this, _$identity);





@override
String toString() {
  return 'RasterTask(context: $context, boundary: $boundary, hash: $hash, dirty: $dirty, animating: $animating, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$RasterTaskCopyWith<$Res> implements $RasterTaskCopyWith<$Res> {
  factory _$RasterTaskCopyWith(_RasterTask value, $Res Function(_RasterTask) _then) = __$RasterTaskCopyWithImpl;
@override @useResult
$Res call({
 String context, GlobalKey boundary, int hash, bool dirty, bool animating, List<int> bytes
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
@override @pragma('vm:prefer-inline') $Res call({Object? context = null,Object? boundary = null,Object? hash = null,Object? dirty = null,Object? animating = null,Object? bytes = null,}) {
  return _then(_RasterTask(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,boundary: null == boundary ? _self.boundary : boundary // ignore: cast_nullable_to_non_nullable
as GlobalKey,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,animating: null == animating ? _self.animating : animating // ignore: cast_nullable_to_non_nullable
as bool,bytes: null == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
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

// dart format on

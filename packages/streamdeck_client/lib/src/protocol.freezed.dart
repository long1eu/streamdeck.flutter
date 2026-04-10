// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'protocol.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionInfo {

  String get action;

  String get context;

  String get device;

  ContextPayload get payload;

  /// Create a copy of ActionInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActionInfoCopyWith<ActionInfo> get copyWith => _$ActionInfoCopyWithImpl<ActionInfo>(this as ActionInfo, _$identity);

  /// Serializes this ActionInfo to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ActionInfo &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'ActionInfo(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $ActionInfoCopyWith<$Res> {
  factory $ActionInfoCopyWith(ActionInfo value, $Res Function(ActionInfo) _then) = _$ActionInfoCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$ActionInfoCopyWithImpl<$Res>
    implements $ActionInfoCopyWith<$Res> {
  _$ActionInfoCopyWithImpl(this._self, this._then);

  final ActionInfo _self;
  final $Res Function(ActionInfo) _then;

  /// Create a copy of ActionInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of ActionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _ActionInfo value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionInfo value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionInfo value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _ActionInfo() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _ActionInfo():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, ContextPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _ActionInfo() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _ActionInfo extends ActionInfo {
  const _ActionInfo({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _ActionInfo.fromJson(Map<String, dynamic> json) => _$ActionInfoFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final ContextPayload payload;

  /// Create a copy of ActionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActionInfoCopyWith<_ActionInfo> get copyWith => __$ActionInfoCopyWithImpl<_ActionInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ActionInfoToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _ActionInfo &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'ActionInfo(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$ActionInfoCopyWith<$Res> implements $ActionInfoCopyWith<$Res> {
  factory _$ActionInfoCopyWith(_ActionInfo value, $Res Function(_ActionInfo) _then) = __$ActionInfoCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  @override $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$ActionInfoCopyWithImpl<$Res>
    implements _$ActionInfoCopyWith<$Res> {
  __$ActionInfoCopyWithImpl(this._self, this._then);

  final _ActionInfo _self;
  final $Res Function(_ActionInfo) _then;

  /// Create a copy of ActionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_ActionInfo(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of ActionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$WillDisappearEvent {

  String get action;

  String get context;

  String get device;

  ContextPayload get payload;

  /// Create a copy of WillDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WillDisappearEventCopyWith<WillDisappearEvent> get copyWith =>
      _$WillDisappearEventCopyWithImpl<WillDisappearEvent>(this as WillDisappearEvent, _$identity);

  /// Serializes this WillDisappearEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is WillDisappearEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'WillDisappearEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $WillDisappearEventCopyWith<$Res> {
  factory $WillDisappearEventCopyWith(WillDisappearEvent value,
      $Res Function(WillDisappearEvent) _then) = _$WillDisappearEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$WillDisappearEventCopyWithImpl<$Res>
    implements $WillDisappearEventCopyWith<$Res> {
  _$WillDisappearEventCopyWithImpl(this._self, this._then);

  final WillDisappearEvent _self;
  final $Res Function(WillDisappearEvent) _then;

  /// Create a copy of WillDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of WillDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [WillDisappearEvent].
extension WillDisappearEventPatterns on WillDisappearEvent {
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

  TResult Function( _WillDisappearEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _WillDisappearEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WillDisappearEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _WillDisappearEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WillDisappearEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _WillDisappearEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _WillDisappearEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _WillDisappearEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, ContextPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _WillDisappearEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _WillDisappearEvent extends WillDisappearEvent {
  const _WillDisappearEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _WillDisappearEvent.fromJson(Map<String, dynamic> json) => _$WillDisappearEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final ContextPayload payload;

  /// Create a copy of WillDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WillDisappearEventCopyWith<_WillDisappearEvent> get copyWith =>
      __$WillDisappearEventCopyWithImpl<_WillDisappearEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WillDisappearEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _WillDisappearEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'WillDisappearEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$WillDisappearEventCopyWith<$Res> implements $WillDisappearEventCopyWith<$Res> {
  factory _$WillDisappearEventCopyWith(_WillDisappearEvent value,
      $Res Function(_WillDisappearEvent) _then) = __$WillDisappearEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  @override $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$WillDisappearEventCopyWithImpl<$Res>
    implements _$WillDisappearEventCopyWith<$Res> {
  __$WillDisappearEventCopyWithImpl(this._self, this._then);

  final _WillDisappearEvent _self;
  final $Res Function(_WillDisappearEvent) _then;

  /// Create a copy of WillDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_WillDisappearEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of WillDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$DidReceiveSettingsEvent {

  String get action;

  String get context;

  String get device;

  ContextPayload get payload;

  /// Create a copy of DidReceiveSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DidReceiveSettingsEventCopyWith<DidReceiveSettingsEvent> get copyWith =>
      _$DidReceiveSettingsEventCopyWithImpl<DidReceiveSettingsEvent>(this as DidReceiveSettingsEvent, _$identity);

  /// Serializes this DidReceiveSettingsEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DidReceiveSettingsEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DidReceiveSettingsEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DidReceiveSettingsEventCopyWith<$Res> {
  factory $DidReceiveSettingsEventCopyWith(DidReceiveSettingsEvent value,
      $Res Function(DidReceiveSettingsEvent) _then) = _$DidReceiveSettingsEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$DidReceiveSettingsEventCopyWithImpl<$Res>
    implements $DidReceiveSettingsEventCopyWith<$Res> {
  _$DidReceiveSettingsEventCopyWithImpl(this._self, this._then);

  final DidReceiveSettingsEvent _self;
  final $Res Function(DidReceiveSettingsEvent) _then;

  /// Create a copy of DidReceiveSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of DidReceiveSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DidReceiveSettingsEvent].
extension DidReceiveSettingsEventPatterns on DidReceiveSettingsEvent {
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

  TResult Function( _DidReceiveSettingsEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DidReceiveSettingsEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DidReceiveSettingsEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveSettingsEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DidReceiveSettingsEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveSettingsEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DidReceiveSettingsEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveSettingsEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, ContextPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveSettingsEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DidReceiveSettingsEvent extends DidReceiveSettingsEvent {
  const _DidReceiveSettingsEvent(
      {required this.action, required this.context, required this.device, required this.payload}) : super._();

  factory _DidReceiveSettingsEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveSettingsEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final ContextPayload payload;

  /// Create a copy of DidReceiveSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DidReceiveSettingsEventCopyWith<_DidReceiveSettingsEvent> get copyWith =>
      __$DidReceiveSettingsEventCopyWithImpl<_DidReceiveSettingsEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DidReceiveSettingsEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DidReceiveSettingsEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DidReceiveSettingsEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DidReceiveSettingsEventCopyWith<$Res> implements $DidReceiveSettingsEventCopyWith<$Res> {
  factory _$DidReceiveSettingsEventCopyWith(_DidReceiveSettingsEvent value,
      $Res Function(_DidReceiveSettingsEvent) _then) = __$DidReceiveSettingsEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  @override $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$DidReceiveSettingsEventCopyWithImpl<$Res>
    implements _$DidReceiveSettingsEventCopyWith<$Res> {
  __$DidReceiveSettingsEventCopyWithImpl(this._self, this._then);

  final _DidReceiveSettingsEvent _self;
  final $Res Function(_DidReceiveSettingsEvent) _then;

  /// Create a copy of DidReceiveSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_DidReceiveSettingsEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of DidReceiveSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$KeyDownEvent {

  String get action;

  String get context;

  String get device;

  KeyPayload get payload;

  /// Create a copy of KeyDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KeyDownEventCopyWith<KeyDownEvent> get copyWith =>
      _$KeyDownEventCopyWithImpl<KeyDownEvent>(this as KeyDownEvent, _$identity);

  /// Serializes this KeyDownEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is KeyDownEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'KeyDownEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $KeyDownEventCopyWith<$Res> {
  factory $KeyDownEventCopyWith(KeyDownEvent value, $Res Function(KeyDownEvent) _then) = _$KeyDownEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, KeyPayload payload
  });


  $KeyPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$KeyDownEventCopyWithImpl<$Res>
    implements $KeyDownEventCopyWith<$Res> {
  _$KeyDownEventCopyWithImpl(this._self, this._then);

  final KeyDownEvent _self;
  final $Res Function(KeyDownEvent) _then;

  /// Create a copy of KeyDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as KeyPayload,
    ));
  }

  /// Create a copy of KeyDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KeyPayloadCopyWith<$Res> get payload {
    return $KeyPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [KeyDownEvent].
extension KeyDownEventPatterns on KeyDownEvent {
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

  TResult Function( _KeyDownEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _KeyDownEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyDownEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _KeyDownEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyDownEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _KeyDownEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, KeyPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _KeyDownEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, KeyPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _KeyDownEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, KeyPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _KeyDownEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _KeyDownEvent extends KeyDownEvent {
  const _KeyDownEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _KeyDownEvent.fromJson(Map<String, dynamic> json) => _$KeyDownEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final KeyPayload payload;

  /// Create a copy of KeyDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KeyDownEventCopyWith<_KeyDownEvent> get copyWith => __$KeyDownEventCopyWithImpl<_KeyDownEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KeyDownEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _KeyDownEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'KeyDownEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$KeyDownEventCopyWith<$Res> implements $KeyDownEventCopyWith<$Res> {
  factory _$KeyDownEventCopyWith(_KeyDownEvent value, $Res Function(_KeyDownEvent) _then) = __$KeyDownEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, KeyPayload payload
  });


  @override $KeyPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$KeyDownEventCopyWithImpl<$Res>
    implements _$KeyDownEventCopyWith<$Res> {
  __$KeyDownEventCopyWithImpl(this._self, this._then);

  final _KeyDownEvent _self;
  final $Res Function(_KeyDownEvent) _then;

  /// Create a copy of KeyDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_KeyDownEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as KeyPayload,
    ));
  }

  /// Create a copy of KeyDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KeyPayloadCopyWith<$Res> get payload {
    return $KeyPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$KeyUpEvent {

  String get action;

  String get context;

  String get device;

  KeyPayload get payload;

  /// Create a copy of KeyUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KeyUpEventCopyWith<KeyUpEvent> get copyWith => _$KeyUpEventCopyWithImpl<KeyUpEvent>(this as KeyUpEvent, _$identity);

  /// Serializes this KeyUpEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is KeyUpEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'KeyUpEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $KeyUpEventCopyWith<$Res> {
  factory $KeyUpEventCopyWith(KeyUpEvent value, $Res Function(KeyUpEvent) _then) = _$KeyUpEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, KeyPayload payload
  });


  $KeyPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$KeyUpEventCopyWithImpl<$Res>
    implements $KeyUpEventCopyWith<$Res> {
  _$KeyUpEventCopyWithImpl(this._self, this._then);

  final KeyUpEvent _self;
  final $Res Function(KeyUpEvent) _then;

  /// Create a copy of KeyUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as KeyPayload,
    ));
  }

  /// Create a copy of KeyUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KeyPayloadCopyWith<$Res> get payload {
    return $KeyPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [KeyUpEvent].
extension KeyUpEventPatterns on KeyUpEvent {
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

  TResult Function( _KeyUpEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _KeyUpEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyUpEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _KeyUpEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyUpEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _KeyUpEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, KeyPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _KeyUpEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, KeyPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _KeyUpEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, KeyPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _KeyUpEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _KeyUpEvent extends KeyUpEvent {
  const _KeyUpEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _KeyUpEvent.fromJson(Map<String, dynamic> json) => _$KeyUpEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final KeyPayload payload;

  /// Create a copy of KeyUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KeyUpEventCopyWith<_KeyUpEvent> get copyWith => __$KeyUpEventCopyWithImpl<_KeyUpEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KeyUpEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _KeyUpEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'KeyUpEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$KeyUpEventCopyWith<$Res> implements $KeyUpEventCopyWith<$Res> {
  factory _$KeyUpEventCopyWith(_KeyUpEvent value, $Res Function(_KeyUpEvent) _then) = __$KeyUpEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, KeyPayload payload
  });


  @override $KeyPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$KeyUpEventCopyWithImpl<$Res>
    implements _$KeyUpEventCopyWith<$Res> {
  __$KeyUpEventCopyWithImpl(this._self, this._then);

  final _KeyUpEvent _self;
  final $Res Function(_KeyUpEvent) _then;

  /// Create a copy of KeyUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_KeyUpEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as KeyPayload,
    ));
  }

  /// Create a copy of KeyUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KeyPayloadCopyWith<$Res> get payload {
    return $KeyPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$DialRotateEvent {

  String get action;

  String get context;

  String get device;

  DialRotatePayload get payload;

  /// Create a copy of DialRotateEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DialRotateEventCopyWith<DialRotateEvent> get copyWith =>
      _$DialRotateEventCopyWithImpl<DialRotateEvent>(this as DialRotateEvent, _$identity);

  /// Serializes this DialRotateEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DialRotateEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DialRotateEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DialRotateEventCopyWith<$Res> {
  factory $DialRotateEventCopyWith(DialRotateEvent value,
      $Res Function(DialRotateEvent) _then) = _$DialRotateEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, DialRotatePayload payload
  });


  $DialRotatePayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$DialRotateEventCopyWithImpl<$Res>
    implements $DialRotateEventCopyWith<$Res> {
  _$DialRotateEventCopyWithImpl(this._self, this._then);

  final DialRotateEvent _self;
  final $Res Function(DialRotateEvent) _then;

  /// Create a copy of DialRotateEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as DialRotatePayload,
    ));
  }

  /// Create a copy of DialRotateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DialRotatePayloadCopyWith<$Res> get payload {
    return $DialRotatePayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DialRotateEvent].
extension DialRotateEventPatterns on DialRotateEvent {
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

  TResult Function( _DialRotateEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DialRotateEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DialRotateEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DialRotateEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DialRotateEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DialRotateEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, DialRotatePayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DialRotateEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, DialRotatePayload payload) $default,) {final _that = this;
  switch (_that) {
  case _DialRotateEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, DialRotatePayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _DialRotateEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DialRotateEvent extends DialRotateEvent {
  const _DialRotateEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _DialRotateEvent.fromJson(Map<String, dynamic> json) => _$DialRotateEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final DialRotatePayload payload;

  /// Create a copy of DialRotateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DialRotateEventCopyWith<_DialRotateEvent> get copyWith =>
      __$DialRotateEventCopyWithImpl<_DialRotateEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DialRotateEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DialRotateEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DialRotateEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DialRotateEventCopyWith<$Res> implements $DialRotateEventCopyWith<$Res> {
  factory _$DialRotateEventCopyWith(_DialRotateEvent value,
      $Res Function(_DialRotateEvent) _then) = __$DialRotateEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, DialRotatePayload payload
  });


  @override $DialRotatePayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$DialRotateEventCopyWithImpl<$Res>
    implements _$DialRotateEventCopyWith<$Res> {
  __$DialRotateEventCopyWithImpl(this._self, this._then);

  final _DialRotateEvent _self;
  final $Res Function(_DialRotateEvent) _then;

  /// Create a copy of DialRotateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_DialRotateEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as DialRotatePayload,
    ));
  }

  /// Create a copy of DialRotateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DialRotatePayloadCopyWith<$Res> get payload {
    return $DialRotatePayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$DialDownEvent {

  String get action;

  String get context;

  String get device;

  DialPressPayload get payload;

  /// Create a copy of DialDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DialDownEventCopyWith<DialDownEvent> get copyWith =>
      _$DialDownEventCopyWithImpl<DialDownEvent>(this as DialDownEvent, _$identity);

  /// Serializes this DialDownEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DialDownEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DialDownEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DialDownEventCopyWith<$Res> {
  factory $DialDownEventCopyWith(DialDownEvent value, $Res Function(DialDownEvent) _then) = _$DialDownEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, DialPressPayload payload
  });


  $DialPressPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$DialDownEventCopyWithImpl<$Res>
    implements $DialDownEventCopyWith<$Res> {
  _$DialDownEventCopyWithImpl(this._self, this._then);

  final DialDownEvent _self;
  final $Res Function(DialDownEvent) _then;

  /// Create a copy of DialDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as DialPressPayload,
    ));
  }

  /// Create a copy of DialDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DialPressPayloadCopyWith<$Res> get payload {
    return $DialPressPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DialDownEvent].
extension DialDownEventPatterns on DialDownEvent {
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

  TResult Function( _DialDownEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DialDownEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DialDownEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DialDownEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DialDownEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DialDownEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, DialPressPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DialDownEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, DialPressPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _DialDownEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, DialPressPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _DialDownEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DialDownEvent extends DialDownEvent {
  const _DialDownEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _DialDownEvent.fromJson(Map<String, dynamic> json) => _$DialDownEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final DialPressPayload payload;

  /// Create a copy of DialDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DialDownEventCopyWith<_DialDownEvent> get copyWith =>
      __$DialDownEventCopyWithImpl<_DialDownEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DialDownEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DialDownEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DialDownEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DialDownEventCopyWith<$Res> implements $DialDownEventCopyWith<$Res> {
  factory _$DialDownEventCopyWith(_DialDownEvent value,
      $Res Function(_DialDownEvent) _then) = __$DialDownEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, DialPressPayload payload
  });


  @override $DialPressPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$DialDownEventCopyWithImpl<$Res>
    implements _$DialDownEventCopyWith<$Res> {
  __$DialDownEventCopyWithImpl(this._self, this._then);

  final _DialDownEvent _self;
  final $Res Function(_DialDownEvent) _then;

  /// Create a copy of DialDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_DialDownEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as DialPressPayload,
    ));
  }

  /// Create a copy of DialDownEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DialPressPayloadCopyWith<$Res> get payload {
    return $DialPressPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$DialUpEvent {

  String get action;

  String get context;

  String get device;

  DialPressPayload get payload;

  /// Create a copy of DialUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DialUpEventCopyWith<DialUpEvent> get copyWith =>
      _$DialUpEventCopyWithImpl<DialUpEvent>(this as DialUpEvent, _$identity);

  /// Serializes this DialUpEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DialUpEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DialUpEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DialUpEventCopyWith<$Res> {
  factory $DialUpEventCopyWith(DialUpEvent value, $Res Function(DialUpEvent) _then) = _$DialUpEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, DialPressPayload payload
  });


  $DialPressPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$DialUpEventCopyWithImpl<$Res>
    implements $DialUpEventCopyWith<$Res> {
  _$DialUpEventCopyWithImpl(this._self, this._then);

  final DialUpEvent _self;
  final $Res Function(DialUpEvent) _then;

  /// Create a copy of DialUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as DialPressPayload,
    ));
  }

  /// Create a copy of DialUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DialPressPayloadCopyWith<$Res> get payload {
    return $DialPressPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DialUpEvent].
extension DialUpEventPatterns on DialUpEvent {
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

  TResult Function( _DialUpEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DialUpEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DialUpEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DialUpEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DialUpEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DialUpEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, DialPressPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DialUpEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, DialPressPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _DialUpEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, DialPressPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _DialUpEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DialUpEvent extends DialUpEvent {
  const _DialUpEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _DialUpEvent.fromJson(Map<String, dynamic> json) => _$DialUpEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final DialPressPayload payload;

  /// Create a copy of DialUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DialUpEventCopyWith<_DialUpEvent> get copyWith => __$DialUpEventCopyWithImpl<_DialUpEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DialUpEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DialUpEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DialUpEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DialUpEventCopyWith<$Res> implements $DialUpEventCopyWith<$Res> {
  factory _$DialUpEventCopyWith(_DialUpEvent value, $Res Function(_DialUpEvent) _then) = __$DialUpEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, DialPressPayload payload
  });


  @override $DialPressPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$DialUpEventCopyWithImpl<$Res>
    implements _$DialUpEventCopyWith<$Res> {
  __$DialUpEventCopyWithImpl(this._self, this._then);

  final _DialUpEvent _self;
  final $Res Function(_DialUpEvent) _then;

  /// Create a copy of DialUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_DialUpEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as DialPressPayload,
    ));
  }

  /// Create a copy of DialUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DialPressPayloadCopyWith<$Res> get payload {
    return $DialPressPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$TouchTapEvent {

  String get action;

  String get context;

  String get device;

  TouchTapPayload get payload;

  /// Create a copy of TouchTapEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouchTapEventCopyWith<TouchTapEvent> get copyWith =>
      _$TouchTapEventCopyWithImpl<TouchTapEvent>(this as TouchTapEvent, _$identity);

  /// Serializes this TouchTapEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is TouchTapEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'TouchTapEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $TouchTapEventCopyWith<$Res> {
  factory $TouchTapEventCopyWith(TouchTapEvent value, $Res Function(TouchTapEvent) _then) = _$TouchTapEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, TouchTapPayload payload
  });


  $TouchTapPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$TouchTapEventCopyWithImpl<$Res>
    implements $TouchTapEventCopyWith<$Res> {
  _$TouchTapEventCopyWithImpl(this._self, this._then);

  final TouchTapEvent _self;
  final $Res Function(TouchTapEvent) _then;

  /// Create a copy of TouchTapEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as TouchTapPayload,
    ));
  }

  /// Create a copy of TouchTapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TouchTapPayloadCopyWith<$Res> get payload {
    return $TouchTapPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [TouchTapEvent].
extension TouchTapEventPatterns on TouchTapEvent {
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

  TResult Function( _TouchTapEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _TouchTapEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TouchTapEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _TouchTapEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TouchTapEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _TouchTapEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, TouchTapPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _TouchTapEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, TouchTapPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _TouchTapEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, TouchTapPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _TouchTapEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _TouchTapEvent extends TouchTapEvent {
  const _TouchTapEvent({required this.action, required this.context, required this.device, required this.payload})
      : super._();

  factory _TouchTapEvent.fromJson(Map<String, dynamic> json) => _$TouchTapEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final TouchTapPayload payload;

  /// Create a copy of TouchTapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TouchTapEventCopyWith<_TouchTapEvent> get copyWith =>
      __$TouchTapEventCopyWithImpl<_TouchTapEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TouchTapEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _TouchTapEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'TouchTapEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$TouchTapEventCopyWith<$Res> implements $TouchTapEventCopyWith<$Res> {
  factory _$TouchTapEventCopyWith(_TouchTapEvent value,
      $Res Function(_TouchTapEvent) _then) = __$TouchTapEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, TouchTapPayload payload
  });


  @override $TouchTapPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$TouchTapEventCopyWithImpl<$Res>
    implements _$TouchTapEventCopyWith<$Res> {
  __$TouchTapEventCopyWithImpl(this._self, this._then);

  final _TouchTapEvent _self;
  final $Res Function(_TouchTapEvent) _then;

  /// Create a copy of TouchTapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_TouchTapEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as TouchTapPayload,
    ));
  }

  /// Create a copy of TouchTapEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TouchTapPayloadCopyWith<$Res> get payload {
    return $TouchTapPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$TitleParametersDidChangeEvent {

  String get action;

  String get context;

  String get device;

  TitleParametersDidChangePayload get payload;

  /// Create a copy of TitleParametersDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TitleParametersDidChangeEventCopyWith<TitleParametersDidChangeEvent> get copyWith =>
      _$TitleParametersDidChangeEventCopyWithImpl<TitleParametersDidChangeEvent>(
          this as TitleParametersDidChangeEvent, _$identity);

  /// Serializes this TitleParametersDidChangeEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is TitleParametersDidChangeEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'TitleParametersDidChangeEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $TitleParametersDidChangeEventCopyWith<$Res> {
  factory $TitleParametersDidChangeEventCopyWith(TitleParametersDidChangeEvent value,
      $Res Function(TitleParametersDidChangeEvent) _then) = _$TitleParametersDidChangeEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, TitleParametersDidChangePayload payload
  });


  $TitleParametersDidChangePayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$TitleParametersDidChangeEventCopyWithImpl<$Res>
    implements $TitleParametersDidChangeEventCopyWith<$Res> {
  _$TitleParametersDidChangeEventCopyWithImpl(this._self, this._then);

  final TitleParametersDidChangeEvent _self;
  final $Res Function(TitleParametersDidChangeEvent) _then;

  /// Create a copy of TitleParametersDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as TitleParametersDidChangePayload,
    ));
  }

  /// Create a copy of TitleParametersDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TitleParametersDidChangePayloadCopyWith<$Res> get payload {
    return $TitleParametersDidChangePayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [TitleParametersDidChangeEvent].
extension TitleParametersDidChangeEventPatterns on TitleParametersDidChangeEvent {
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

  TResult Function( _TitleParametersDidChangeEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _TitleParametersDidChangeEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TitleParametersDidChangeEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _TitleParametersDidChangeEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TitleParametersDidChangeEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _TitleParametersDidChangeEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, TitleParametersDidChangePayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _TitleParametersDidChangeEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, TitleParametersDidChangePayload payload) $default,) {final _that = this;
  switch (_that) {
  case _TitleParametersDidChangeEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, TitleParametersDidChangePayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _TitleParametersDidChangeEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _TitleParametersDidChangeEvent extends TitleParametersDidChangeEvent {
  const _TitleParametersDidChangeEvent(
      {required this.action, required this.context, required this.device, required this.payload}) : super._();

  factory _TitleParametersDidChangeEvent.fromJson(Map<String, dynamic> json) =>
      _$TitleParametersDidChangeEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final TitleParametersDidChangePayload payload;

  /// Create a copy of TitleParametersDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TitleParametersDidChangeEventCopyWith<_TitleParametersDidChangeEvent> get copyWith =>
      __$TitleParametersDidChangeEventCopyWithImpl<_TitleParametersDidChangeEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TitleParametersDidChangeEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _TitleParametersDidChangeEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'TitleParametersDidChangeEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$TitleParametersDidChangeEventCopyWith<$Res>
    implements $TitleParametersDidChangeEventCopyWith<$Res> {
  factory _$TitleParametersDidChangeEventCopyWith(_TitleParametersDidChangeEvent value,
      $Res Function(_TitleParametersDidChangeEvent) _then) = __$TitleParametersDidChangeEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, TitleParametersDidChangePayload payload
  });


  @override $TitleParametersDidChangePayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$TitleParametersDidChangeEventCopyWithImpl<$Res>
    implements _$TitleParametersDidChangeEventCopyWith<$Res> {
  __$TitleParametersDidChangeEventCopyWithImpl(this._self, this._then);

  final _TitleParametersDidChangeEvent _self;
  final $Res Function(_TitleParametersDidChangeEvent) _then;

  /// Create a copy of TitleParametersDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_TitleParametersDidChangeEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as TitleParametersDidChangePayload,
    ));
  }

  /// Create a copy of TitleParametersDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TitleParametersDidChangePayloadCopyWith<$Res> get payload {
    return $TitleParametersDidChangePayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$PropertyInspectorDidAppearEvent {

  String get action;

  String get context;

  String get device;

  /// Create a copy of PropertyInspectorDidAppearEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PropertyInspectorDidAppearEventCopyWith<PropertyInspectorDidAppearEvent> get copyWith =>
      _$PropertyInspectorDidAppearEventCopyWithImpl<PropertyInspectorDidAppearEvent>(
          this as PropertyInspectorDidAppearEvent, _$identity);

  /// Serializes this PropertyInspectorDidAppearEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is PropertyInspectorDidAppearEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device);

  @override
  String toString() {
    return 'PropertyInspectorDidAppearEvent(action: $action, context: $context, device: $device)';
  }


}

/// @nodoc
abstract mixin class $PropertyInspectorDidAppearEventCopyWith<$Res> {
  factory $PropertyInspectorDidAppearEventCopyWith(PropertyInspectorDidAppearEvent value,
      $Res Function(PropertyInspectorDidAppearEvent) _then) = _$PropertyInspectorDidAppearEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device
  });


}

/// @nodoc
class _$PropertyInspectorDidAppearEventCopyWithImpl<$Res>
    implements $PropertyInspectorDidAppearEventCopyWith<$Res> {
  _$PropertyInspectorDidAppearEventCopyWithImpl(this._self, this._then);

  final PropertyInspectorDidAppearEvent _self;
  final $Res Function(PropertyInspectorDidAppearEvent) _then;

  /// Create a copy of PropertyInspectorDidAppearEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String,
    ));
  }

}


/// Adds pattern-matching-related methods to [PropertyInspectorDidAppearEvent].
extension PropertyInspectorDidAppearEventPatterns on PropertyInspectorDidAppearEvent {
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

  TResult Function( _PropertyInspectorDidAppearEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _PropertyInspectorDidAppearEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyInspectorDidAppearEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _PropertyInspectorDidAppearEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyInspectorDidAppearEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _PropertyInspectorDidAppearEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _PropertyInspectorDidAppearEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device) $default,) {final _that = this;
  switch (_that) {
  case _PropertyInspectorDidAppearEvent():
  return $default(_that.action,_that.context,_that.device);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device)? $default,) {final _that = this;
  switch (_that) {
  case _PropertyInspectorDidAppearEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _PropertyInspectorDidAppearEvent extends PropertyInspectorDidAppearEvent {
  const _PropertyInspectorDidAppearEvent({required this.action, required this.context, required this.device})
      : super._();

  factory _PropertyInspectorDidAppearEvent.fromJson(Map<String, dynamic> json) =>
      _$PropertyInspectorDidAppearEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;

  /// Create a copy of PropertyInspectorDidAppearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PropertyInspectorDidAppearEventCopyWith<_PropertyInspectorDidAppearEvent> get copyWith =>
      __$PropertyInspectorDidAppearEventCopyWithImpl<_PropertyInspectorDidAppearEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PropertyInspectorDidAppearEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _PropertyInspectorDidAppearEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device);

  @override
  String toString() {
    return 'PropertyInspectorDidAppearEvent(action: $action, context: $context, device: $device)';
  }


}

/// @nodoc
abstract mixin class _$PropertyInspectorDidAppearEventCopyWith<$Res>
    implements $PropertyInspectorDidAppearEventCopyWith<$Res> {
  factory _$PropertyInspectorDidAppearEventCopyWith(_PropertyInspectorDidAppearEvent value,
      $Res Function(_PropertyInspectorDidAppearEvent) _then) = __$PropertyInspectorDidAppearEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device
  });


}

/// @nodoc
class __$PropertyInspectorDidAppearEventCopyWithImpl<$Res>
    implements _$PropertyInspectorDidAppearEventCopyWith<$Res> {
  __$PropertyInspectorDidAppearEventCopyWithImpl(this._self, this._then);

  final _PropertyInspectorDidAppearEvent _self;
  final $Res Function(_PropertyInspectorDidAppearEvent) _then;

  /// Create a copy of PropertyInspectorDidAppearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null,}) {
    return _then(_PropertyInspectorDidAppearEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String,
    ));
  }


}


/// @nodoc
mixin _$PropertyInspectorDidDisappearEvent {

  String get action;

  String get context;

  String get device;

  /// Create a copy of PropertyInspectorDidDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PropertyInspectorDidDisappearEventCopyWith<PropertyInspectorDidDisappearEvent> get copyWith =>
      _$PropertyInspectorDidDisappearEventCopyWithImpl<PropertyInspectorDidDisappearEvent>(
          this as PropertyInspectorDidDisappearEvent, _$identity);

  /// Serializes this PropertyInspectorDidDisappearEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is PropertyInspectorDidDisappearEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device);

  @override
  String toString() {
    return 'PropertyInspectorDidDisappearEvent(action: $action, context: $context, device: $device)';
  }


}

/// @nodoc
abstract mixin class $PropertyInspectorDidDisappearEventCopyWith<$Res> {
  factory $PropertyInspectorDidDisappearEventCopyWith(PropertyInspectorDidDisappearEvent value,
      $Res Function(PropertyInspectorDidDisappearEvent) _then) = _$PropertyInspectorDidDisappearEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device
  });


}

/// @nodoc
class _$PropertyInspectorDidDisappearEventCopyWithImpl<$Res>
    implements $PropertyInspectorDidDisappearEventCopyWith<$Res> {
  _$PropertyInspectorDidDisappearEventCopyWithImpl(this._self, this._then);

  final PropertyInspectorDidDisappearEvent _self;
  final $Res Function(PropertyInspectorDidDisappearEvent) _then;

  /// Create a copy of PropertyInspectorDidDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String,
    ));
  }

}


/// Adds pattern-matching-related methods to [PropertyInspectorDidDisappearEvent].
extension PropertyInspectorDidDisappearEventPatterns on PropertyInspectorDidDisappearEvent {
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

  TResult Function( _PropertyInspectorDidDisappearEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _PropertyInspectorDidDisappearEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyInspectorDidDisappearEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _PropertyInspectorDidDisappearEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyInspectorDidDisappearEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _PropertyInspectorDidDisappearEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _PropertyInspectorDidDisappearEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device) $default,) {final _that = this;
  switch (_that) {
  case _PropertyInspectorDidDisappearEvent():
  return $default(_that.action,_that.context,_that.device);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device)? $default,) {final _that = this;
  switch (_that) {
  case _PropertyInspectorDidDisappearEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _PropertyInspectorDidDisappearEvent extends PropertyInspectorDidDisappearEvent {
  const _PropertyInspectorDidDisappearEvent({required this.action, required this.context, required this.device})
      : super._();

  factory _PropertyInspectorDidDisappearEvent.fromJson(Map<String, dynamic> json) =>
      _$PropertyInspectorDidDisappearEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;

  /// Create a copy of PropertyInspectorDidDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PropertyInspectorDidDisappearEventCopyWith<_PropertyInspectorDidDisappearEvent> get copyWith =>
      __$PropertyInspectorDidDisappearEventCopyWithImpl<_PropertyInspectorDidDisappearEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PropertyInspectorDidDisappearEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _PropertyInspectorDidDisappearEvent &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device);

  @override
  String toString() {
    return 'PropertyInspectorDidDisappearEvent(action: $action, context: $context, device: $device)';
  }


}

/// @nodoc
abstract mixin class _$PropertyInspectorDidDisappearEventCopyWith<$Res>
    implements $PropertyInspectorDidDisappearEventCopyWith<$Res> {
  factory _$PropertyInspectorDidDisappearEventCopyWith(_PropertyInspectorDidDisappearEvent value,
      $Res Function(_PropertyInspectorDidDisappearEvent) _then) = __$PropertyInspectorDidDisappearEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device
  });


}

/// @nodoc
class __$PropertyInspectorDidDisappearEventCopyWithImpl<$Res>
    implements _$PropertyInspectorDidDisappearEventCopyWith<$Res> {
  __$PropertyInspectorDidDisappearEventCopyWithImpl(this._self, this._then);

  final _PropertyInspectorDidDisappearEvent _self;
  final $Res Function(_PropertyInspectorDidDisappearEvent) _then;

  /// Create a copy of PropertyInspectorDidDisappearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null,}) {
    return _then(_PropertyInspectorDidDisappearEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String,
    ));
  }


}


/// @nodoc
mixin _$DidReceiveResourcesEvent {

  String get action;

  String get context;

  String get device;

  ContextPayload get payload;

  /// Create a copy of DidReceiveResourcesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DidReceiveResourcesEventCopyWith<DidReceiveResourcesEvent> get copyWith =>
      _$DidReceiveResourcesEventCopyWithImpl<DidReceiveResourcesEvent>(this as DidReceiveResourcesEvent, _$identity);

  /// Serializes this DidReceiveResourcesEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DidReceiveResourcesEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DidReceiveResourcesEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DidReceiveResourcesEventCopyWith<$Res> {
  factory $DidReceiveResourcesEventCopyWith(DidReceiveResourcesEvent value,
      $Res Function(DidReceiveResourcesEvent) _then) = _$DidReceiveResourcesEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$DidReceiveResourcesEventCopyWithImpl<$Res>
    implements $DidReceiveResourcesEventCopyWith<$Res> {
  _$DidReceiveResourcesEventCopyWithImpl(this._self, this._then);

  final DidReceiveResourcesEvent _self;
  final $Res Function(DidReceiveResourcesEvent) _then;

  /// Create a copy of DidReceiveResourcesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of DidReceiveResourcesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DidReceiveResourcesEvent].
extension DidReceiveResourcesEventPatterns on DidReceiveResourcesEvent {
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

  TResult Function( _DidReceiveResourcesEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DidReceiveResourcesEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DidReceiveResourcesEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveResourcesEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DidReceiveResourcesEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveResourcesEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DidReceiveResourcesEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, String device, ContextPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveResourcesEvent():
  return $default(_that.action,_that.context,_that.device,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, String device, ContextPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveResourcesEvent() when $default != null:
  return $default(_that.action,_that.context,_that.device,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DidReceiveResourcesEvent extends DidReceiveResourcesEvent {
  const _DidReceiveResourcesEvent(
      {required this.action, required this.context, required this.device, required this.payload}) : super._();

  factory _DidReceiveResourcesEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveResourcesEventFromJson(json);

  @override final String action;
  @override final String context;
  @override final String device;
  @override final ContextPayload payload;

  /// Create a copy of DidReceiveResourcesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DidReceiveResourcesEventCopyWith<_DidReceiveResourcesEvent> get copyWith =>
      __$DidReceiveResourcesEventCopyWithImpl<_DidReceiveResourcesEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DidReceiveResourcesEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DidReceiveResourcesEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        (identical(other.device, device) || other.device == device) &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, device, payload);

  @override
  String toString() {
    return 'DidReceiveResourcesEvent(action: $action, context: $context, device: $device, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DidReceiveResourcesEventCopyWith<$Res> implements $DidReceiveResourcesEventCopyWith<$Res> {
  factory _$DidReceiveResourcesEventCopyWith(_DidReceiveResourcesEvent value,
      $Res Function(_DidReceiveResourcesEvent) _then) = __$DidReceiveResourcesEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, String device, ContextPayload payload
  });


  @override $ContextPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$DidReceiveResourcesEventCopyWithImpl<$Res>
    implements _$DidReceiveResourcesEventCopyWith<$Res> {
  __$DidReceiveResourcesEventCopyWithImpl(this._self, this._then);

  final _DidReceiveResourcesEvent _self;
  final $Res Function(_DidReceiveResourcesEvent) _then;

  /// Create a copy of DidReceiveResourcesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? device = null, Object? payload = null,}) {
    return _then(_DidReceiveResourcesEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as ContextPayload,
    ));
  }

  /// Create a copy of DidReceiveResourcesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<$Res> get payload {
    return $ContextPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$ApplicationDidLaunchEvent {

  ApplicationPayload get payload;

  /// Create a copy of ApplicationDidLaunchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplicationDidLaunchEventCopyWith<ApplicationDidLaunchEvent> get copyWith =>
      _$ApplicationDidLaunchEventCopyWithImpl<ApplicationDidLaunchEvent>(this as ApplicationDidLaunchEvent, _$identity);

  /// Serializes this ApplicationDidLaunchEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ApplicationDidLaunchEvent &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, payload);

  @override
  String toString() {
    return 'ApplicationDidLaunchEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $ApplicationDidLaunchEventCopyWith<$Res> {
  factory $ApplicationDidLaunchEventCopyWith(ApplicationDidLaunchEvent value,
      $Res Function(ApplicationDidLaunchEvent) _then) = _$ApplicationDidLaunchEventCopyWithImpl;

  @useResult
  $Res call({
    ApplicationPayload payload
  });


  $ApplicationPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$ApplicationDidLaunchEventCopyWithImpl<$Res>
    implements $ApplicationDidLaunchEventCopyWith<$Res> {
  _$ApplicationDidLaunchEventCopyWithImpl(this._self, this._then);

  final ApplicationDidLaunchEvent _self;
  final $Res Function(ApplicationDidLaunchEvent) _then;

  /// Create a copy of ApplicationDidLaunchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? payload = null,}) {
    return _then(_self.copyWith(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as ApplicationPayload,
    ));
  }

  /// Create a copy of ApplicationDidLaunchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApplicationPayloadCopyWith<$Res> get payload {
    return $ApplicationPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [ApplicationDidLaunchEvent].
extension ApplicationDidLaunchEventPatterns on ApplicationDidLaunchEvent {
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

  TResult Function( _ApplicationDidLaunchEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _ApplicationDidLaunchEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationDidLaunchEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _ApplicationDidLaunchEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationDidLaunchEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _ApplicationDidLaunchEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApplicationPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _ApplicationDidLaunchEvent() when $default != null:
  return $default(_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApplicationPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _ApplicationDidLaunchEvent():
  return $default(_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApplicationPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _ApplicationDidLaunchEvent() when $default != null:
  return $default(_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _ApplicationDidLaunchEvent extends ApplicationDidLaunchEvent {
  const _ApplicationDidLaunchEvent({required this.payload}) : super._();

  factory _ApplicationDidLaunchEvent.fromJson(Map<String, dynamic> json) => _$ApplicationDidLaunchEventFromJson(json);

  @override final ApplicationPayload payload;

  /// Create a copy of ApplicationDidLaunchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ApplicationDidLaunchEventCopyWith<_ApplicationDidLaunchEvent> get copyWith =>
      __$ApplicationDidLaunchEventCopyWithImpl<_ApplicationDidLaunchEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ApplicationDidLaunchEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _ApplicationDidLaunchEvent &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, payload);

  @override
  String toString() {
    return 'ApplicationDidLaunchEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$ApplicationDidLaunchEventCopyWith<$Res> implements $ApplicationDidLaunchEventCopyWith<$Res> {
  factory _$ApplicationDidLaunchEventCopyWith(_ApplicationDidLaunchEvent value,
      $Res Function(_ApplicationDidLaunchEvent) _then) = __$ApplicationDidLaunchEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    ApplicationPayload payload
  });


  @override $ApplicationPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$ApplicationDidLaunchEventCopyWithImpl<$Res>
    implements _$ApplicationDidLaunchEventCopyWith<$Res> {
  __$ApplicationDidLaunchEventCopyWithImpl(this._self, this._then);

  final _ApplicationDidLaunchEvent _self;
  final $Res Function(_ApplicationDidLaunchEvent) _then;

  /// Create a copy of ApplicationDidLaunchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? payload = null,}) {
    return _then(_ApplicationDidLaunchEvent(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as ApplicationPayload,
    ));
  }

  /// Create a copy of ApplicationDidLaunchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApplicationPayloadCopyWith<$Res> get payload {
    return $ApplicationPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$ApplicationDidTerminateEvent {

  ApplicationPayload get payload;

  /// Create a copy of ApplicationDidTerminateEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplicationDidTerminateEventCopyWith<ApplicationDidTerminateEvent> get copyWith =>
      _$ApplicationDidTerminateEventCopyWithImpl<ApplicationDidTerminateEvent>(
          this as ApplicationDidTerminateEvent, _$identity);

  /// Serializes this ApplicationDidTerminateEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ApplicationDidTerminateEvent &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, payload);

  @override
  String toString() {
    return 'ApplicationDidTerminateEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $ApplicationDidTerminateEventCopyWith<$Res> {
  factory $ApplicationDidTerminateEventCopyWith(ApplicationDidTerminateEvent value,
      $Res Function(ApplicationDidTerminateEvent) _then) = _$ApplicationDidTerminateEventCopyWithImpl;

  @useResult
  $Res call({
    ApplicationPayload payload
  });


  $ApplicationPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class _$ApplicationDidTerminateEventCopyWithImpl<$Res>
    implements $ApplicationDidTerminateEventCopyWith<$Res> {
  _$ApplicationDidTerminateEventCopyWithImpl(this._self, this._then);

  final ApplicationDidTerminateEvent _self;
  final $Res Function(ApplicationDidTerminateEvent) _then;

  /// Create a copy of ApplicationDidTerminateEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? payload = null,}) {
    return _then(_self.copyWith(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as ApplicationPayload,
    ));
  }

  /// Create a copy of ApplicationDidTerminateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApplicationPayloadCopyWith<$Res> get payload {
    return $ApplicationPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// Adds pattern-matching-related methods to [ApplicationDidTerminateEvent].
extension ApplicationDidTerminateEventPatterns on ApplicationDidTerminateEvent {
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

  TResult Function( _ApplicationDidTerminateEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _ApplicationDidTerminateEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationDidTerminateEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _ApplicationDidTerminateEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationDidTerminateEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _ApplicationDidTerminateEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApplicationPayload payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _ApplicationDidTerminateEvent() when $default != null:
  return $default(_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApplicationPayload payload) $default,) {final _that = this;
  switch (_that) {
  case _ApplicationDidTerminateEvent():
  return $default(_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApplicationPayload payload)? $default,) {final _that = this;
  switch (_that) {
  case _ApplicationDidTerminateEvent() when $default != null:
  return $default(_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _ApplicationDidTerminateEvent extends ApplicationDidTerminateEvent {
  const _ApplicationDidTerminateEvent({required this.payload}) : super._();

  factory _ApplicationDidTerminateEvent.fromJson(Map<String, dynamic> json) =>
      _$ApplicationDidTerminateEventFromJson(json);

  @override final ApplicationPayload payload;

  /// Create a copy of ApplicationDidTerminateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ApplicationDidTerminateEventCopyWith<_ApplicationDidTerminateEvent> get copyWith =>
      __$ApplicationDidTerminateEventCopyWithImpl<_ApplicationDidTerminateEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ApplicationDidTerminateEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _ApplicationDidTerminateEvent &&
        (identical(other.payload, payload) || other.payload == payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, payload);

  @override
  String toString() {
    return 'ApplicationDidTerminateEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$ApplicationDidTerminateEventCopyWith<$Res>
    implements $ApplicationDidTerminateEventCopyWith<$Res> {
  factory _$ApplicationDidTerminateEventCopyWith(_ApplicationDidTerminateEvent value,
      $Res Function(_ApplicationDidTerminateEvent) _then) = __$ApplicationDidTerminateEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    ApplicationPayload payload
  });


  @override $ApplicationPayloadCopyWith<$Res> get payload;

}

/// @nodoc
class __$ApplicationDidTerminateEventCopyWithImpl<$Res>
    implements _$ApplicationDidTerminateEventCopyWith<$Res> {
  __$ApplicationDidTerminateEventCopyWithImpl(this._self, this._then);

  final _ApplicationDidTerminateEvent _self;
  final $Res Function(_ApplicationDidTerminateEvent) _then;

  /// Create a copy of ApplicationDidTerminateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? payload = null,}) {
    return _then(_ApplicationDidTerminateEvent(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as ApplicationPayload,
    ));
  }

  /// Create a copy of ApplicationDidTerminateEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApplicationPayloadCopyWith<$Res> get payload {
    return $ApplicationPayloadCopyWith<$Res>(_self.payload, (value) {
      return _then(_self.copyWith(payload: value));
    });
  }
}


/// @nodoc
mixin _$DeviceDidConnectEvent {

  String get device;

  Map<String, dynamic> get deviceInfo;

  /// Create a copy of DeviceDidConnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceDidConnectEventCopyWith<DeviceDidConnectEvent> get copyWith =>
      _$DeviceDidConnectEventCopyWithImpl<DeviceDidConnectEvent>(this as DeviceDidConnectEvent, _$identity);

  /// Serializes this DeviceDidConnectEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceDidConnectEvent &&
        (identical(other.device, device) || other.device == device) &&
        const DeepCollectionEquality().equals(other.deviceInfo, deviceInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, device, const DeepCollectionEquality().hash(deviceInfo));

  @override
  String toString() {
    return 'DeviceDidConnectEvent(device: $device, deviceInfo: $deviceInfo)';
  }


}

/// @nodoc
abstract mixin class $DeviceDidConnectEventCopyWith<$Res> {
  factory $DeviceDidConnectEventCopyWith(DeviceDidConnectEvent value,
      $Res Function(DeviceDidConnectEvent) _then) = _$DeviceDidConnectEventCopyWithImpl;

  @useResult
  $Res call({
    String device, Map<String, dynamic> deviceInfo
  });


}

/// @nodoc
class _$DeviceDidConnectEventCopyWithImpl<$Res>
    implements $DeviceDidConnectEventCopyWith<$Res> {
  _$DeviceDidConnectEventCopyWithImpl(this._self, this._then);

  final DeviceDidConnectEvent _self;
  final $Res Function(DeviceDidConnectEvent) _then;

  /// Create a copy of DeviceDidConnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? device = null, Object? deviceInfo = null,}) {
    return _then(_self.copyWith(
      device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
      as String, deviceInfo: null == deviceInfo ? _self.deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
    as Map<String, dynamic>,
    ));
  }

}


/// Adds pattern-matching-related methods to [DeviceDidConnectEvent].
extension DeviceDidConnectEventPatterns on DeviceDidConnectEvent {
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

  TResult Function( _DeviceDidConnectEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DeviceDidConnectEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceDidConnectEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DeviceDidConnectEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceDidConnectEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DeviceDidConnectEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String device, Map<String, dynamic> deviceInfo)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DeviceDidConnectEvent() when $default != null:
  return $default(_that.device,_that.deviceInfo);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String device, Map<String, dynamic> deviceInfo) $default,) {final _that = this;
  switch (_that) {
  case _DeviceDidConnectEvent():
  return $default(_that.device,_that.deviceInfo);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String device, Map<String, dynamic> deviceInfo)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceDidConnectEvent() when $default != null:
  return $default(_that.device,_that.deviceInfo);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceDidConnectEvent extends DeviceDidConnectEvent {
  const _DeviceDidConnectEvent({required this.device, required final Map<String, dynamic> deviceInfo})
      : _deviceInfo = deviceInfo,
        super._();

  factory _DeviceDidConnectEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidConnectEventFromJson(json);

  @override final String device;
  final Map<String, dynamic> _deviceInfo;

  @override Map<String, dynamic> get deviceInfo {
    if (_deviceInfo is EqualUnmodifiableMapView) return _deviceInfo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_deviceInfo);
  }


  /// Create a copy of DeviceDidConnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceDidConnectEventCopyWith<_DeviceDidConnectEvent> get copyWith =>
      __$DeviceDidConnectEventCopyWithImpl<_DeviceDidConnectEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceDidConnectEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceDidConnectEvent &&
        (identical(other.device, device) || other.device == device) &&
        const DeepCollectionEquality().equals(other._deviceInfo, _deviceInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, device, const DeepCollectionEquality().hash(_deviceInfo));

  @override
  String toString() {
    return 'DeviceDidConnectEvent(device: $device, deviceInfo: $deviceInfo)';
  }


}

/// @nodoc
abstract mixin class _$DeviceDidConnectEventCopyWith<$Res> implements $DeviceDidConnectEventCopyWith<$Res> {
  factory _$DeviceDidConnectEventCopyWith(_DeviceDidConnectEvent value,
      $Res Function(_DeviceDidConnectEvent) _then) = __$DeviceDidConnectEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String device, Map<String, dynamic> deviceInfo
  });


}

/// @nodoc
class __$DeviceDidConnectEventCopyWithImpl<$Res>
    implements _$DeviceDidConnectEventCopyWith<$Res> {
  __$DeviceDidConnectEventCopyWithImpl(this._self, this._then);

  final _DeviceDidConnectEvent _self;
  final $Res Function(_DeviceDidConnectEvent) _then;

  /// Create a copy of DeviceDidConnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? device = null, Object? deviceInfo = null,}) {
    return _then(_DeviceDidConnectEvent(
      device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
      as String,
      deviceInfo: null == deviceInfo ? _self._deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
      as Map<String, dynamic>,
    ));
  }


}


/// @nodoc
mixin _$DeviceDidDisconnectEvent {

  String get device;

  /// Create a copy of DeviceDidDisconnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceDidDisconnectEventCopyWith<DeviceDidDisconnectEvent> get copyWith =>
      _$DeviceDidDisconnectEventCopyWithImpl<DeviceDidDisconnectEvent>(this as DeviceDidDisconnectEvent, _$identity);

  /// Serializes this DeviceDidDisconnectEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceDidDisconnectEvent &&
        (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'DeviceDidDisconnectEvent(device: $device)';
  }


}

/// @nodoc
abstract mixin class $DeviceDidDisconnectEventCopyWith<$Res> {
  factory $DeviceDidDisconnectEventCopyWith(DeviceDidDisconnectEvent value,
      $Res Function(DeviceDidDisconnectEvent) _then) = _$DeviceDidDisconnectEventCopyWithImpl;

  @useResult
  $Res call({
    String device
  });


}

/// @nodoc
class _$DeviceDidDisconnectEventCopyWithImpl<$Res>
    implements $DeviceDidDisconnectEventCopyWith<$Res> {
  _$DeviceDidDisconnectEventCopyWithImpl(this._self, this._then);

  final DeviceDidDisconnectEvent _self;
  final $Res Function(DeviceDidDisconnectEvent) _then;

  /// Create a copy of DeviceDidDisconnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? device = null,}) {
    return _then(_self.copyWith(
      device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }

}


/// Adds pattern-matching-related methods to [DeviceDidDisconnectEvent].
extension DeviceDidDisconnectEventPatterns on DeviceDidDisconnectEvent {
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

  TResult Function( _DeviceDidDisconnectEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DeviceDidDisconnectEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceDidDisconnectEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DeviceDidDisconnectEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceDidDisconnectEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DeviceDidDisconnectEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String device)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DeviceDidDisconnectEvent() when $default != null:
  return $default(_that.device);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String device) $default,) {final _that = this;
  switch (_that) {
  case _DeviceDidDisconnectEvent():
  return $default(_that.device);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String device)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceDidDisconnectEvent() when $default != null:
  return $default(_that.device);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceDidDisconnectEvent extends DeviceDidDisconnectEvent {
  const _DeviceDidDisconnectEvent({required this.device}) : super._();

  factory _DeviceDidDisconnectEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidDisconnectEventFromJson(json);

  @override final String device;

  /// Create a copy of DeviceDidDisconnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceDidDisconnectEventCopyWith<_DeviceDidDisconnectEvent> get copyWith =>
      __$DeviceDidDisconnectEventCopyWithImpl<_DeviceDidDisconnectEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceDidDisconnectEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceDidDisconnectEvent &&
        (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'DeviceDidDisconnectEvent(device: $device)';
  }


}

/// @nodoc
abstract mixin class _$DeviceDidDisconnectEventCopyWith<$Res> implements $DeviceDidDisconnectEventCopyWith<$Res> {
  factory _$DeviceDidDisconnectEventCopyWith(_DeviceDidDisconnectEvent value,
      $Res Function(_DeviceDidDisconnectEvent) _then) = __$DeviceDidDisconnectEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String device
  });


}

/// @nodoc
class __$DeviceDidDisconnectEventCopyWithImpl<$Res>
    implements _$DeviceDidDisconnectEventCopyWith<$Res> {
  __$DeviceDidDisconnectEventCopyWithImpl(this._self, this._then);

  final _DeviceDidDisconnectEvent _self;
  final $Res Function(_DeviceDidDisconnectEvent) _then;

  /// Create a copy of DeviceDidDisconnectEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? device = null,}) {
    return _then(_DeviceDidDisconnectEvent(
      device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }


}


/// @nodoc
mixin _$DeviceDidChangeEvent {

  String get device;

  Map<String, dynamic> get deviceInfo;

  /// Create a copy of DeviceDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceDidChangeEventCopyWith<DeviceDidChangeEvent> get copyWith =>
      _$DeviceDidChangeEventCopyWithImpl<DeviceDidChangeEvent>(this as DeviceDidChangeEvent, _$identity);

  /// Serializes this DeviceDidChangeEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceDidChangeEvent &&
        (identical(other.device, device) || other.device == device) &&
        const DeepCollectionEquality().equals(other.deviceInfo, deviceInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, device, const DeepCollectionEquality().hash(deviceInfo));

  @override
  String toString() {
    return 'DeviceDidChangeEvent(device: $device, deviceInfo: $deviceInfo)';
  }


}

/// @nodoc
abstract mixin class $DeviceDidChangeEventCopyWith<$Res> {
  factory $DeviceDidChangeEventCopyWith(DeviceDidChangeEvent value,
      $Res Function(DeviceDidChangeEvent) _then) = _$DeviceDidChangeEventCopyWithImpl;

  @useResult
  $Res call({
    String device, Map<String, dynamic> deviceInfo
  });


}

/// @nodoc
class _$DeviceDidChangeEventCopyWithImpl<$Res>
    implements $DeviceDidChangeEventCopyWith<$Res> {
  _$DeviceDidChangeEventCopyWithImpl(this._self, this._then);

  final DeviceDidChangeEvent _self;
  final $Res Function(DeviceDidChangeEvent) _then;

  /// Create a copy of DeviceDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? device = null, Object? deviceInfo = null,}) {
    return _then(_self.copyWith(
      device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
      as String, deviceInfo: null == deviceInfo ? _self.deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
    as Map<String, dynamic>,
    ));
  }

}


/// Adds pattern-matching-related methods to [DeviceDidChangeEvent].
extension DeviceDidChangeEventPatterns on DeviceDidChangeEvent {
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

  TResult Function( _DeviceDidChangeEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DeviceDidChangeEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceDidChangeEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DeviceDidChangeEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceDidChangeEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DeviceDidChangeEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String device, Map<String, dynamic> deviceInfo)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DeviceDidChangeEvent() when $default != null:
  return $default(_that.device,_that.deviceInfo);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String device, Map<String, dynamic> deviceInfo) $default,) {final _that = this;
  switch (_that) {
  case _DeviceDidChangeEvent():
  return $default(_that.device,_that.deviceInfo);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String device, Map<String, dynamic> deviceInfo)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceDidChangeEvent() when $default != null:
  return $default(_that.device,_that.deviceInfo);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceDidChangeEvent extends DeviceDidChangeEvent {
  const _DeviceDidChangeEvent({required this.device, required final Map<String, dynamic> deviceInfo})
      : _deviceInfo = deviceInfo,
        super._();

  factory _DeviceDidChangeEvent.fromJson(Map<String, dynamic> json) => _$DeviceDidChangeEventFromJson(json);

  @override final String device;
  final Map<String, dynamic> _deviceInfo;

  @override Map<String, dynamic> get deviceInfo {
    if (_deviceInfo is EqualUnmodifiableMapView) return _deviceInfo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_deviceInfo);
  }


  /// Create a copy of DeviceDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceDidChangeEventCopyWith<_DeviceDidChangeEvent> get copyWith =>
      __$DeviceDidChangeEventCopyWithImpl<_DeviceDidChangeEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceDidChangeEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceDidChangeEvent &&
        (identical(other.device, device) || other.device == device) &&
        const DeepCollectionEquality().equals(other._deviceInfo, _deviceInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, device, const DeepCollectionEquality().hash(_deviceInfo));

  @override
  String toString() {
    return 'DeviceDidChangeEvent(device: $device, deviceInfo: $deviceInfo)';
  }


}

/// @nodoc
abstract mixin class _$DeviceDidChangeEventCopyWith<$Res> implements $DeviceDidChangeEventCopyWith<$Res> {
  factory _$DeviceDidChangeEventCopyWith(_DeviceDidChangeEvent value,
      $Res Function(_DeviceDidChangeEvent) _then) = __$DeviceDidChangeEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String device, Map<String, dynamic> deviceInfo
  });


}

/// @nodoc
class __$DeviceDidChangeEventCopyWithImpl<$Res>
    implements _$DeviceDidChangeEventCopyWith<$Res> {
  __$DeviceDidChangeEventCopyWithImpl(this._self, this._then);

  final _DeviceDidChangeEvent _self;
  final $Res Function(_DeviceDidChangeEvent) _then;

  /// Create a copy of DeviceDidChangeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? device = null, Object? deviceInfo = null,}) {
    return _then(_DeviceDidChangeEvent(
      device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
      as String,
      deviceInfo: null == deviceInfo ? _self._deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
      as Map<String, dynamic>,
    ));
  }


}


/// @nodoc
mixin _$DidReceiveGlobalSettingsEvent {

  Map<String, Object?> get payload;

  /// Create a copy of DidReceiveGlobalSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DidReceiveGlobalSettingsEventCopyWith<DidReceiveGlobalSettingsEvent> get copyWith =>
      _$DidReceiveGlobalSettingsEventCopyWithImpl<DidReceiveGlobalSettingsEvent>(
          this as DidReceiveGlobalSettingsEvent, _$identity);

  /// Serializes this DidReceiveGlobalSettingsEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DidReceiveGlobalSettingsEvent &&
        const DeepCollectionEquality().equals(other.payload, payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(payload));

  @override
  String toString() {
    return 'DidReceiveGlobalSettingsEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DidReceiveGlobalSettingsEventCopyWith<$Res> {
  factory $DidReceiveGlobalSettingsEventCopyWith(DidReceiveGlobalSettingsEvent value,
      $Res Function(DidReceiveGlobalSettingsEvent) _then) = _$DidReceiveGlobalSettingsEventCopyWithImpl;

  @useResult
  $Res call({
    Map<String, Object?> payload
  });


}

/// @nodoc
class _$DidReceiveGlobalSettingsEventCopyWithImpl<$Res>
    implements $DidReceiveGlobalSettingsEventCopyWith<$Res> {
  _$DidReceiveGlobalSettingsEventCopyWithImpl(this._self, this._then);

  final DidReceiveGlobalSettingsEvent _self;
  final $Res Function(DidReceiveGlobalSettingsEvent) _then;

  /// Create a copy of DidReceiveGlobalSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? payload = null,}) {
    return _then(_self.copyWith(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
    ));
  }

}


/// Adds pattern-matching-related methods to [DidReceiveGlobalSettingsEvent].
extension DidReceiveGlobalSettingsEventPatterns on DidReceiveGlobalSettingsEvent {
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

  TResult Function( _DidReceiveGlobalSettingsEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DidReceiveGlobalSettingsEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DidReceiveGlobalSettingsEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveGlobalSettingsEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DidReceiveGlobalSettingsEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveGlobalSettingsEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DidReceiveGlobalSettingsEvent() when $default != null:
  return $default(_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> payload) $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveGlobalSettingsEvent():
  return $default(_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> payload)? $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveGlobalSettingsEvent() when $default != null:
  return $default(_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DidReceiveGlobalSettingsEvent extends DidReceiveGlobalSettingsEvent {
  const _DidReceiveGlobalSettingsEvent({required final Map<String, Object?> payload})
      : _payload = payload,
        super._();

  factory _DidReceiveGlobalSettingsEvent.fromJson(Map<String, dynamic> json) =>
      _$DidReceiveGlobalSettingsEventFromJson(json);

  final Map<String, Object?> _payload;

  @override Map<String, Object?> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }


  /// Create a copy of DidReceiveGlobalSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DidReceiveGlobalSettingsEventCopyWith<_DidReceiveGlobalSettingsEvent> get copyWith =>
      __$DidReceiveGlobalSettingsEventCopyWithImpl<_DidReceiveGlobalSettingsEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DidReceiveGlobalSettingsEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DidReceiveGlobalSettingsEvent &&
        const DeepCollectionEquality().equals(other._payload, _payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_payload));

  @override
  String toString() {
    return 'DidReceiveGlobalSettingsEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DidReceiveGlobalSettingsEventCopyWith<$Res>
    implements $DidReceiveGlobalSettingsEventCopyWith<$Res> {
  factory _$DidReceiveGlobalSettingsEventCopyWith(_DidReceiveGlobalSettingsEvent value,
      $Res Function(_DidReceiveGlobalSettingsEvent) _then) = __$DidReceiveGlobalSettingsEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String, Object?> payload
  });


}

/// @nodoc
class __$DidReceiveGlobalSettingsEventCopyWithImpl<$Res>
    implements _$DidReceiveGlobalSettingsEventCopyWith<$Res> {
  __$DidReceiveGlobalSettingsEventCopyWithImpl(this._self, this._then);

  final _DidReceiveGlobalSettingsEvent _self;
  final $Res Function(_DidReceiveGlobalSettingsEvent) _then;

  /// Create a copy of DidReceiveGlobalSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? payload = null,}) {
    return _then(_DidReceiveGlobalSettingsEvent(
      payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
    ));
  }


}


/// @nodoc
mixin _$SendToPluginEvent {

  String get action;

  String get context;

  Map<String, Object?> get payload;

  /// Create a copy of SendToPluginEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendToPluginEventCopyWith<SendToPluginEvent> get copyWith =>
      _$SendToPluginEventCopyWithImpl<SendToPluginEvent>(this as SendToPluginEvent, _$identity);

  /// Serializes this SendToPluginEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is SendToPluginEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        const DeepCollectionEquality().equals(other.payload, payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, const DeepCollectionEquality().hash(payload));

  @override
  String toString() {
    return 'SendToPluginEvent(action: $action, context: $context, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $SendToPluginEventCopyWith<$Res> {
  factory $SendToPluginEventCopyWith(SendToPluginEvent value,
      $Res Function(SendToPluginEvent) _then) = _$SendToPluginEventCopyWithImpl;

  @useResult
  $Res call({
    String action, String context, Map<String, Object?> payload
  });


}

/// @nodoc
class _$SendToPluginEventCopyWithImpl<$Res>
    implements $SendToPluginEventCopyWith<$Res> {
  _$SendToPluginEventCopyWithImpl(this._self, this._then);

  final SendToPluginEvent _self;
  final $Res Function(SendToPluginEvent) _then;

  /// Create a copy of SendToPluginEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? context = null, Object? payload = null,}) {
    return _then(_self.copyWith(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
    as Map<String, Object?>,
    ));
  }

}


/// Adds pattern-matching-related methods to [SendToPluginEvent].
extension SendToPluginEventPatterns on SendToPluginEvent {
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

  TResult Function( _SendToPluginEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _SendToPluginEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SendToPluginEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _SendToPluginEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SendToPluginEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _SendToPluginEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action, String context, Map<String, Object?> payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _SendToPluginEvent() when $default != null:
  return $default(_that.action,_that.context,_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action, String context, Map<String, Object?> payload) $default,) {final _that = this;
  switch (_that) {
  case _SendToPluginEvent():
  return $default(_that.action,_that.context,_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action, String context, Map<String, Object?> payload)? $default,) {final _that = this;
  switch (_that) {
  case _SendToPluginEvent() when $default != null:
  return $default(_that.action,_that.context,_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _SendToPluginEvent extends SendToPluginEvent {
  const _SendToPluginEvent({required this.action, required this.context, final Map<String, Object?> payload = const {}})
      : _payload = payload,
        super._();

  factory _SendToPluginEvent.fromJson(Map<String, dynamic> json) => _$SendToPluginEventFromJson(json);

  @override final String action;
  @override final String context;
  final Map<String, Object?> _payload;

  @override
  @JsonKey()
  Map<String, Object?> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }


  /// Create a copy of SendToPluginEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SendToPluginEventCopyWith<_SendToPluginEvent> get copyWith =>
      __$SendToPluginEventCopyWithImpl<_SendToPluginEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SendToPluginEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _SendToPluginEvent &&
        (identical(other.action, action) || other.action == action) &&
        (identical(other.context, context) || other.context == context) &&
        const DeepCollectionEquality().equals(other._payload, _payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action, context, const DeepCollectionEquality().hash(_payload));

  @override
  String toString() {
    return 'SendToPluginEvent(action: $action, context: $context, payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$SendToPluginEventCopyWith<$Res> implements $SendToPluginEventCopyWith<$Res> {
  factory _$SendToPluginEventCopyWith(_SendToPluginEvent value,
      $Res Function(_SendToPluginEvent) _then) = __$SendToPluginEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    String action, String context, Map<String, Object?> payload
  });


}

/// @nodoc
class __$SendToPluginEventCopyWithImpl<$Res>
    implements _$SendToPluginEventCopyWith<$Res> {
  __$SendToPluginEventCopyWithImpl(this._self, this._then);

  final _SendToPluginEvent _self;
  final $Res Function(_SendToPluginEvent) _then;

  /// Create a copy of SendToPluginEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? action = null, Object? context = null, Object? payload = null,}) {
    return _then(_SendToPluginEvent(
      action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
      as String, context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
    as String, payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
    as Map<String, Object?>,
    ));
  }


}


/// @nodoc
mixin _$SystemDidWakeUpEvent {


  /// Serializes this SystemDidWakeUpEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is SystemDidWakeUpEvent);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SystemDidWakeUpEvent()';
  }


}

/// @nodoc
class $SystemDidWakeUpEventCopyWith<$Res> {
  $SystemDidWakeUpEventCopyWith(SystemDidWakeUpEvent _, $Res Function(SystemDidWakeUpEvent) __);
}


/// Adds pattern-matching-related methods to [SystemDidWakeUpEvent].
extension SystemDidWakeUpEventPatterns on SystemDidWakeUpEvent {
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

  TResult Function( _SystemDidWakeUpEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _SystemDidWakeUpEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SystemDidWakeUpEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _SystemDidWakeUpEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SystemDidWakeUpEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _SystemDidWakeUpEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function()? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _SystemDidWakeUpEvent() when $default != null:
  return $default();case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function() $default,) {final _that = this;
  switch (_that) {
  case _SystemDidWakeUpEvent():
  return $default();}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function()? $default,) {final _that = this;
  switch (_that) {
  case _SystemDidWakeUpEvent() when $default != null:
  return $default();case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _SystemDidWakeUpEvent extends SystemDidWakeUpEvent {
  const _SystemDidWakeUpEvent() : super._();

  factory _SystemDidWakeUpEvent.fromJson(Map<String, dynamic> json) => _$SystemDidWakeUpEventFromJson(json);


  @override
  Map<String, dynamic> toJson() {
    return _$SystemDidWakeUpEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _SystemDidWakeUpEvent);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SystemDidWakeUpEvent()';
  }


}

/// @nodoc
class _$SystemDidWakeUpEventCopyWith<$Res> implements $SystemDidWakeUpEventCopyWith<$Res> {
  _$SystemDidWakeUpEventCopyWith(_SystemDidWakeUpEvent _, $Res Function(_SystemDidWakeUpEvent) __);
}

/// @nodoc
class __$SystemDidWakeUpEventCopyWithImpl<$Res>
    implements _$SystemDidWakeUpEventCopyWith<$Res> {
  __$SystemDidWakeUpEventCopyWithImpl(this._self, this._then);

  final _SystemDidWakeUpEvent _self;
  final $Res Function(_SystemDidWakeUpEvent) _then;


}


/// @nodoc
mixin _$DidReceiveDeepLinkEvent {

  Map<String, Object?> get payload;

  /// Create a copy of DidReceiveDeepLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DidReceiveDeepLinkEventCopyWith<DidReceiveDeepLinkEvent> get copyWith =>
      _$DidReceiveDeepLinkEventCopyWithImpl<DidReceiveDeepLinkEvent>(this as DidReceiveDeepLinkEvent, _$identity);

  /// Serializes this DidReceiveDeepLinkEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DidReceiveDeepLinkEvent &&
        const DeepCollectionEquality().equals(other.payload, payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(payload));

  @override
  String toString() {
    return 'DidReceiveDeepLinkEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DidReceiveDeepLinkEventCopyWith<$Res> {
  factory $DidReceiveDeepLinkEventCopyWith(DidReceiveDeepLinkEvent value,
      $Res Function(DidReceiveDeepLinkEvent) _then) = _$DidReceiveDeepLinkEventCopyWithImpl;

  @useResult
  $Res call({
    Map<String, Object?> payload
  });


}

/// @nodoc
class _$DidReceiveDeepLinkEventCopyWithImpl<$Res>
    implements $DidReceiveDeepLinkEventCopyWith<$Res> {
  _$DidReceiveDeepLinkEventCopyWithImpl(this._self, this._then);

  final DidReceiveDeepLinkEvent _self;
  final $Res Function(DidReceiveDeepLinkEvent) _then;

  /// Create a copy of DidReceiveDeepLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? payload = null,}) {
    return _then(_self.copyWith(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
    ));
  }

}


/// Adds pattern-matching-related methods to [DidReceiveDeepLinkEvent].
extension DidReceiveDeepLinkEventPatterns on DidReceiveDeepLinkEvent {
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

  TResult Function( _DidReceiveDeepLinkEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DidReceiveDeepLinkEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DidReceiveDeepLinkEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveDeepLinkEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DidReceiveDeepLinkEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveDeepLinkEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DidReceiveDeepLinkEvent() when $default != null:
  return $default(_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> payload) $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveDeepLinkEvent():
  return $default(_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> payload)? $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveDeepLinkEvent() when $default != null:
  return $default(_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DidReceiveDeepLinkEvent extends DidReceiveDeepLinkEvent {
  const _DidReceiveDeepLinkEvent({required final Map<String, Object?> payload})
      : _payload = payload,
        super._();

  factory _DidReceiveDeepLinkEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveDeepLinkEventFromJson(json);

  final Map<String, Object?> _payload;

  @override Map<String, Object?> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }


  /// Create a copy of DidReceiveDeepLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DidReceiveDeepLinkEventCopyWith<_DidReceiveDeepLinkEvent> get copyWith =>
      __$DidReceiveDeepLinkEventCopyWithImpl<_DidReceiveDeepLinkEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DidReceiveDeepLinkEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DidReceiveDeepLinkEvent &&
        const DeepCollectionEquality().equals(other._payload, _payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_payload));

  @override
  String toString() {
    return 'DidReceiveDeepLinkEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DidReceiveDeepLinkEventCopyWith<$Res> implements $DidReceiveDeepLinkEventCopyWith<$Res> {
  factory _$DidReceiveDeepLinkEventCopyWith(_DidReceiveDeepLinkEvent value,
      $Res Function(_DidReceiveDeepLinkEvent) _then) = __$DidReceiveDeepLinkEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String, Object?> payload
  });


}

/// @nodoc
class __$DidReceiveDeepLinkEventCopyWithImpl<$Res>
    implements _$DidReceiveDeepLinkEventCopyWith<$Res> {
  __$DidReceiveDeepLinkEventCopyWithImpl(this._self, this._then);

  final _DidReceiveDeepLinkEvent _self;
  final $Res Function(_DidReceiveDeepLinkEvent) _then;

  /// Create a copy of DidReceiveDeepLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? payload = null,}) {
    return _then(_DidReceiveDeepLinkEvent(
      payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
    ));
  }


}


/// @nodoc
mixin _$DidReceiveSecretsEvent {

  Map<String, Object?> get payload;

  /// Create a copy of DidReceiveSecretsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DidReceiveSecretsEventCopyWith<DidReceiveSecretsEvent> get copyWith =>
      _$DidReceiveSecretsEventCopyWithImpl<DidReceiveSecretsEvent>(this as DidReceiveSecretsEvent, _$identity);

  /// Serializes this DidReceiveSecretsEvent to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DidReceiveSecretsEvent &&
        const DeepCollectionEquality().equals(other.payload, payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(payload));

  @override
  String toString() {
    return 'DidReceiveSecretsEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class $DidReceiveSecretsEventCopyWith<$Res> {
  factory $DidReceiveSecretsEventCopyWith(DidReceiveSecretsEvent value,
      $Res Function(DidReceiveSecretsEvent) _then) = _$DidReceiveSecretsEventCopyWithImpl;

  @useResult
  $Res call({
    Map<String, Object?> payload
  });


}

/// @nodoc
class _$DidReceiveSecretsEventCopyWithImpl<$Res>
    implements $DidReceiveSecretsEventCopyWith<$Res> {
  _$DidReceiveSecretsEventCopyWithImpl(this._self, this._then);

  final DidReceiveSecretsEvent _self;
  final $Res Function(DidReceiveSecretsEvent) _then;

  /// Create a copy of DidReceiveSecretsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? payload = null,}) {
    return _then(_self.copyWith(
      payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
    ));
  }

}


/// Adds pattern-matching-related methods to [DidReceiveSecretsEvent].
extension DidReceiveSecretsEventPatterns on DidReceiveSecretsEvent {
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

  TResult Function( _DidReceiveSecretsEvent value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DidReceiveSecretsEvent() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DidReceiveSecretsEvent value) $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveSecretsEvent():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DidReceiveSecretsEvent value)? $default,){
  final _that = this;
  switch (_that) {
  case _DidReceiveSecretsEvent() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> payload)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DidReceiveSecretsEvent() when $default != null:
  return $default(_that.payload);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> payload) $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveSecretsEvent():
  return $default(_that.payload);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> payload)? $default,) {final _that = this;
  switch (_that) {
  case _DidReceiveSecretsEvent() when $default != null:
  return $default(_that.payload);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DidReceiveSecretsEvent extends DidReceiveSecretsEvent {
  const _DidReceiveSecretsEvent({required final Map<String, Object?> payload})
      : _payload = payload,
        super._();

  factory _DidReceiveSecretsEvent.fromJson(Map<String, dynamic> json) => _$DidReceiveSecretsEventFromJson(json);

  final Map<String, Object?> _payload;

  @override Map<String, Object?> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }


  /// Create a copy of DidReceiveSecretsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DidReceiveSecretsEventCopyWith<_DidReceiveSecretsEvent> get copyWith =>
      __$DidReceiveSecretsEventCopyWithImpl<_DidReceiveSecretsEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DidReceiveSecretsEventToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DidReceiveSecretsEvent &&
        const DeepCollectionEquality().equals(other._payload, _payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_payload));

  @override
  String toString() {
    return 'DidReceiveSecretsEvent(payload: $payload)';
  }


}

/// @nodoc
abstract mixin class _$DidReceiveSecretsEventCopyWith<$Res> implements $DidReceiveSecretsEventCopyWith<$Res> {
  factory _$DidReceiveSecretsEventCopyWith(_DidReceiveSecretsEvent value,
      $Res Function(_DidReceiveSecretsEvent) _then) = __$DidReceiveSecretsEventCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String, Object?> payload
  });


}

/// @nodoc
class __$DidReceiveSecretsEventCopyWithImpl<$Res>
    implements _$DidReceiveSecretsEventCopyWith<$Res> {
  __$DidReceiveSecretsEventCopyWithImpl(this._self, this._then);

  final _DidReceiveSecretsEvent _self;
  final $Res Function(_DidReceiveSecretsEvent) _then;

  /// Create a copy of DidReceiveSecretsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? payload = null,}) {
    return _then(_DidReceiveSecretsEvent(
      payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
    ));
  }


}


/// @nodoc
mixin _$Coordinates {

  int get column;

  int get row;

  /// Create a copy of Coordinates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<Coordinates> get copyWith =>
      _$CoordinatesCopyWithImpl<Coordinates>(this as Coordinates, _$identity);

  /// Serializes this Coordinates to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is Coordinates &&
        (identical(other.column, column) || other.column == column) && (identical(other.row, row) || other.row == row));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, column, row);

  @override
  String toString() {
    return 'Coordinates(column: $column, row: $row)';
  }


}

/// @nodoc
abstract mixin class $CoordinatesCopyWith<$Res> {
  factory $CoordinatesCopyWith(Coordinates value, $Res Function(Coordinates) _then) = _$CoordinatesCopyWithImpl;

  @useResult
  $Res call({
    int column, int row
  });


}

/// @nodoc
class _$CoordinatesCopyWithImpl<$Res>
    implements $CoordinatesCopyWith<$Res> {
  _$CoordinatesCopyWithImpl(this._self, this._then);

  final Coordinates _self;
  final $Res Function(Coordinates) _then;

  /// Create a copy of Coordinates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? column = null, Object? row = null,}) {
    return _then(_self.copyWith(
      column: null == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
      as int, row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
    as int,
    ));
  }

}


/// Adds pattern-matching-related methods to [Coordinates].
extension CoordinatesPatterns on Coordinates {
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

  TResult Function( _Coordinates value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _Coordinates() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Coordinates value) $default,){
  final _that = this;
  switch (_that) {
  case _Coordinates():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Coordinates value)? $default,){
  final _that = this;
  switch (_that) {
  case _Coordinates() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int column, int row)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _Coordinates() when $default != null:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int column, int row) $default,) {final _that = this;
  switch (_that) {
  case _Coordinates():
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int column, int row)? $default,) {final _that = this;
  switch (_that) {
  case _Coordinates() when $default != null:
  return $default(_that.column,_that.row);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _Coordinates implements Coordinates {
  const _Coordinates({required this.column, required this.row});

  factory _Coordinates.fromJson(Map<String, dynamic> json) => _$CoordinatesFromJson(json);

  @override final int column;
  @override final int row;

  /// Create a copy of Coordinates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CoordinatesCopyWith<_Coordinates> get copyWith => __$CoordinatesCopyWithImpl<_Coordinates>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CoordinatesToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _Coordinates &&
        (identical(other.column, column) || other.column == column) && (identical(other.row, row) || other.row == row));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, column, row);

  @override
  String toString() {
    return 'Coordinates(column: $column, row: $row)';
  }


}

/// @nodoc
abstract mixin class _$CoordinatesCopyWith<$Res> implements $CoordinatesCopyWith<$Res> {
  factory _$CoordinatesCopyWith(_Coordinates value, $Res Function(_Coordinates) _then) = __$CoordinatesCopyWithImpl;

  @override
  @useResult
  $Res call({
    int column, int row
  });


}

/// @nodoc
class __$CoordinatesCopyWithImpl<$Res>
    implements _$CoordinatesCopyWith<$Res> {
  __$CoordinatesCopyWithImpl(this._self, this._then);

  final _Coordinates _self;
  final $Res Function(_Coordinates) _then;

  /// Create a copy of Coordinates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? column = null, Object? row = null,}) {
    return _then(_Coordinates(
      column: null == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
      as int, row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
    as int,
    ));
  }


}


/// @nodoc
mixin _$ContextPayload {

  Map<String, Object?> get settings;

  Coordinates get coordinates;

  int get state;

  bool get isInMultiAction;

  ActionType? get controller;

  Map<String, String> get resources;

  /// Create a copy of ContextPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ContextPayloadCopyWith<ContextPayload> get copyWith =>
      _$ContextPayloadCopyWithImpl<ContextPayload>(this as ContextPayload, _$identity);

  /// Serializes this ContextPayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ContextPayload &&
        const DeepCollectionEquality().equals(other.settings, settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.state, state) || other.state == state) &&
        (identical(other.isInMultiAction, isInMultiAction) || other.isInMultiAction == isInMultiAction) &&
        (identical(other.controller, controller) || other.controller == controller) &&
        const DeepCollectionEquality().equals(other.resources, resources));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          const DeepCollectionEquality().hash(settings),
          coordinates,
          state,
          isInMultiAction,
          controller,
          const DeepCollectionEquality().hash(resources));

  @override
  String toString() {
    return 'ContextPayload(settings: $settings, coordinates: $coordinates, state: $state, isInMultiAction: $isInMultiAction, controller: $controller, resources: $resources)';
  }


}

/// @nodoc
abstract mixin class $ContextPayloadCopyWith<$Res> {
  factory $ContextPayloadCopyWith(ContextPayload value,
      $Res Function(ContextPayload) _then) = _$ContextPayloadCopyWithImpl;

  @useResult
  $Res call({
    Map<String,
        Object?> settings, Coordinates coordinates, int state, bool isInMultiAction, ActionType? controller, Map<
        String,
        String> resources
  });


  $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class _$ContextPayloadCopyWithImpl<$Res>
    implements $ContextPayloadCopyWith<$Res> {
  _$ContextPayloadCopyWithImpl(this._self, this._then);

  final ContextPayload _self;
  final $Res Function(ContextPayload) _then;

  /// Create a copy of ContextPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? state = null, Object? isInMultiAction = null, Object? controller = freezed, Object? resources = null,}) {
    return _then(_self.copyWith(
      settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
      as int,
      isInMultiAction: null == isInMultiAction
          ? _self.isInMultiAction
          : isInMultiAction // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as ActionType?,
      resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
      as Map<String, String>,
    ));
  }

  /// Create a copy of ContextPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// Adds pattern-matching-related methods to [ContextPayload].
extension ContextPayloadPatterns on ContextPayload {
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

  TResult Function( _ContextPayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _ContextPayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContextPayload value) $default,){
  final _that = this;
  switch (_that) {
  case _ContextPayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContextPayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _ContextPayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int state, bool isInMultiAction, ActionType? controller, Map<String, String> resources)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _ContextPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.state,_that.isInMultiAction,_that.controller,_that.resources);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int state, bool isInMultiAction, ActionType? controller, Map<String, String> resources) $default,) {final _that = this;
  switch (_that) {
  case _ContextPayload():
  return $default(_that.settings,_that.coordinates,_that.state,_that.isInMultiAction,_that.controller,_that.resources);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> settings, Coordinates coordinates, int state, bool isInMultiAction, ActionType? controller, Map<String, String> resources)? $default,) {final _that = this;
  switch (_that) {
  case _ContextPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.state,_that.isInMultiAction,_that.controller,_that.resources);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _ContextPayload extends ContextPayload {
  const _ContextPayload({final Map<String, Object?> settings = const {
  }, required this.coordinates, this.state = 0, this.isInMultiAction = false, this.controller, final Map<String,
      String> resources = const {}})
      : _settings = settings,
        _resources = resources,
        super._();

  factory _ContextPayload.fromJson(Map<String, dynamic> json) => _$ContextPayloadFromJson(json);

  final Map<String, Object?> _settings;

  @override
  @JsonKey()
  Map<String, Object?> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override final Coordinates coordinates;
  @override
  @JsonKey()
  final int state;
  @override
  @JsonKey()
  final bool isInMultiAction;
  @override final ActionType? controller;
  final Map<String, String> _resources;

  @override
  @JsonKey()
  Map<String, String> get resources {
    if (_resources is EqualUnmodifiableMapView) return _resources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_resources);
  }


  /// Create a copy of ContextPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ContextPayloadCopyWith<_ContextPayload> get copyWith =>
      __$ContextPayloadCopyWithImpl<_ContextPayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ContextPayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _ContextPayload &&
        const DeepCollectionEquality().equals(other._settings, _settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.state, state) || other.state == state) &&
        (identical(other.isInMultiAction, isInMultiAction) || other.isInMultiAction == isInMultiAction) &&
        (identical(other.controller, controller) || other.controller == controller) &&
        const DeepCollectionEquality().equals(other._resources, _resources));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          const DeepCollectionEquality().hash(_settings),
          coordinates,
          state,
          isInMultiAction,
          controller,
          const DeepCollectionEquality().hash(_resources));

  @override
  String toString() {
    return 'ContextPayload(settings: $settings, coordinates: $coordinates, state: $state, isInMultiAction: $isInMultiAction, controller: $controller, resources: $resources)';
  }


}

/// @nodoc
abstract mixin class _$ContextPayloadCopyWith<$Res> implements $ContextPayloadCopyWith<$Res> {
  factory _$ContextPayloadCopyWith(_ContextPayload value,
      $Res Function(_ContextPayload) _then) = __$ContextPayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String,
        Object?> settings, Coordinates coordinates, int state, bool isInMultiAction, ActionType? controller, Map<
        String,
        String> resources
  });


  @override $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class __$ContextPayloadCopyWithImpl<$Res>
    implements _$ContextPayloadCopyWith<$Res> {
  __$ContextPayloadCopyWithImpl(this._self, this._then);

  final _ContextPayload _self;
  final $Res Function(_ContextPayload) _then;

  /// Create a copy of ContextPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? state = null, Object? isInMultiAction = null, Object? controller = freezed, Object? resources = null,}) {
    return _then(_ContextPayload(
      settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
      as int,
      isInMultiAction: null == isInMultiAction
          ? _self.isInMultiAction
          : isInMultiAction // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as ActionType?,
      resources: null == resources ? _self._resources : resources // ignore: cast_nullable_to_non_nullable
      as Map<String, String>,
    ));
  }

  /// Create a copy of ContextPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// @nodoc
mixin _$KeyPayload {

  Map<String, Object?> get settings;

  Coordinates get coordinates;

  int? get state;

  bool get isInMultiAction;

  String? get controller;

  int? get userDesiredState;

  /// Create a copy of KeyPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KeyPayloadCopyWith<KeyPayload> get copyWith => _$KeyPayloadCopyWithImpl<KeyPayload>(this as KeyPayload, _$identity);

  /// Serializes this KeyPayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is KeyPayload &&
        const DeepCollectionEquality().equals(other.settings, settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.state, state) || other.state == state) &&
        (identical(other.isInMultiAction, isInMultiAction) || other.isInMultiAction == isInMultiAction) &&
        (identical(other.controller, controller) || other.controller == controller) &&
        (identical(other.userDesiredState, userDesiredState) || other.userDesiredState == userDesiredState));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          const DeepCollectionEquality().hash(settings),
          coordinates,
          state,
          isInMultiAction,
          controller,
          userDesiredState);

  @override
  String toString() {
    return 'KeyPayload(settings: $settings, coordinates: $coordinates, state: $state, isInMultiAction: $isInMultiAction, controller: $controller, userDesiredState: $userDesiredState)';
  }


}

/// @nodoc
abstract mixin class $KeyPayloadCopyWith<$Res> {
  factory $KeyPayloadCopyWith(KeyPayload value, $Res Function(KeyPayload) _then) = _$KeyPayloadCopyWithImpl;

  @useResult
  $Res call({
    Map<String,
        Object?> settings, Coordinates coordinates, int? state, bool isInMultiAction, String? controller, int? userDesiredState
  });


  $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class _$KeyPayloadCopyWithImpl<$Res>
    implements $KeyPayloadCopyWith<$Res> {
  _$KeyPayloadCopyWithImpl(this._self, this._then);

  final KeyPayload _self;
  final $Res Function(KeyPayload) _then;

  /// Create a copy of KeyPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? state = freezed, Object? isInMultiAction = null, Object? controller = freezed, Object? userDesiredState = freezed,}) {
    return _then(_self.copyWith(
      settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
      as int?,
      isInMultiAction: null == isInMultiAction
          ? _self.isInMultiAction
          : isInMultiAction // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
      userDesiredState: freezed == userDesiredState
          ? _self.userDesiredState
          : userDesiredState // ignore: cast_nullable_to_non_nullable
      as int?,
    ));
  }

  /// Create a copy of KeyPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// Adds pattern-matching-related methods to [KeyPayload].
extension KeyPayloadPatterns on KeyPayload {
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

  TResult Function( _KeyPayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _KeyPayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyPayload value) $default,){
  final _that = this;
  switch (_that) {
  case _KeyPayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyPayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _KeyPayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int? state, bool isInMultiAction, String? controller, int? userDesiredState)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _KeyPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.state,_that.isInMultiAction,_that.controller,_that.userDesiredState);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int? state, bool isInMultiAction, String? controller, int? userDesiredState) $default,) {final _that = this;
  switch (_that) {
  case _KeyPayload():
  return $default(_that.settings,_that.coordinates,_that.state,_that.isInMultiAction,_that.controller,_that.userDesiredState);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> settings, Coordinates coordinates, int? state, bool isInMultiAction, String? controller, int? userDesiredState)? $default,) {final _that = this;
  switch (_that) {
  case _KeyPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.state,_that.isInMultiAction,_that.controller,_that.userDesiredState);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _KeyPayload implements KeyPayload {
  const _KeyPayload({final Map<String, Object?> settings = const {
  }, required this.coordinates, this.state, this.isInMultiAction = false, this.controller, this.userDesiredState})
      : _settings = settings;

  factory _KeyPayload.fromJson(Map<String, dynamic> json) => _$KeyPayloadFromJson(json);

  final Map<String, Object?> _settings;

  @override
  @JsonKey()
  Map<String, Object?> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override final Coordinates coordinates;
  @override final int? state;
  @override
  @JsonKey()
  final bool isInMultiAction;
  @override final String? controller;
  @override final int? userDesiredState;

  /// Create a copy of KeyPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KeyPayloadCopyWith<_KeyPayload> get copyWith => __$KeyPayloadCopyWithImpl<_KeyPayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KeyPayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _KeyPayload &&
        const DeepCollectionEquality().equals(other._settings, _settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.state, state) || other.state == state) &&
        (identical(other.isInMultiAction, isInMultiAction) || other.isInMultiAction == isInMultiAction) &&
        (identical(other.controller, controller) || other.controller == controller) &&
        (identical(other.userDesiredState, userDesiredState) || other.userDesiredState == userDesiredState));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          const DeepCollectionEquality().hash(_settings),
          coordinates,
          state,
          isInMultiAction,
          controller,
          userDesiredState);

  @override
  String toString() {
    return 'KeyPayload(settings: $settings, coordinates: $coordinates, state: $state, isInMultiAction: $isInMultiAction, controller: $controller, userDesiredState: $userDesiredState)';
  }


}

/// @nodoc
abstract mixin class _$KeyPayloadCopyWith<$Res> implements $KeyPayloadCopyWith<$Res> {
  factory _$KeyPayloadCopyWith(_KeyPayload value, $Res Function(_KeyPayload) _then) = __$KeyPayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String,
        Object?> settings, Coordinates coordinates, int? state, bool isInMultiAction, String? controller, int? userDesiredState
  });


  @override $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class __$KeyPayloadCopyWithImpl<$Res>
    implements _$KeyPayloadCopyWith<$Res> {
  __$KeyPayloadCopyWithImpl(this._self, this._then);

  final _KeyPayload _self;
  final $Res Function(_KeyPayload) _then;

  /// Create a copy of KeyPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? state = freezed, Object? isInMultiAction = null, Object? controller = freezed, Object? userDesiredState = freezed,}) {
    return _then(_KeyPayload(
      settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
      as int?,
      isInMultiAction: null == isInMultiAction
          ? _self.isInMultiAction
          : isInMultiAction // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
      userDesiredState: freezed == userDesiredState
          ? _self.userDesiredState
          : userDesiredState // ignore: cast_nullable_to_non_nullable
      as int?,
    ));
  }

  /// Create a copy of KeyPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// @nodoc
mixin _$DialPressPayload {

  Map<String, Object?> get settings;

  Coordinates get coordinates;

  bool get pressed;

  String? get controller;

  /// Create a copy of DialPressPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DialPressPayloadCopyWith<DialPressPayload> get copyWith =>
      _$DialPressPayloadCopyWithImpl<DialPressPayload>(this as DialPressPayload, _$identity);

  /// Serializes this DialPressPayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DialPressPayload &&
        const DeepCollectionEquality().equals(other.settings, settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.pressed, pressed) || other.pressed == pressed) &&
        (identical(other.controller, controller) || other.controller == controller));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(settings), coordinates, pressed, controller);

  @override
  String toString() {
    return 'DialPressPayload(settings: $settings, coordinates: $coordinates, pressed: $pressed, controller: $controller)';
  }


}

/// @nodoc
abstract mixin class $DialPressPayloadCopyWith<$Res> {
  factory $DialPressPayloadCopyWith(DialPressPayload value,
      $Res Function(DialPressPayload) _then) = _$DialPressPayloadCopyWithImpl;

  @useResult
  $Res call({
    Map<String, Object?> settings, Coordinates coordinates, bool pressed, String? controller
  });


  $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class _$DialPressPayloadCopyWithImpl<$Res>
    implements $DialPressPayloadCopyWith<$Res> {
  _$DialPressPayloadCopyWithImpl(this._self, this._then);

  final DialPressPayload _self;
  final $Res Function(DialPressPayload) _then;

  /// Create a copy of DialPressPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? pressed = null, Object? controller = freezed,}) {
    return _then(_self.copyWith(
      settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      pressed: null == pressed ? _self.pressed : pressed // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }

  /// Create a copy of DialPressPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DialPressPayload].
extension DialPressPayloadPatterns on DialPressPayload {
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

  TResult Function( _DialPressPayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DialPressPayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DialPressPayload value) $default,){
  final _that = this;
  switch (_that) {
  case _DialPressPayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DialPressPayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _DialPressPayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, bool pressed, String? controller)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DialPressPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.pressed,_that.controller);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, bool pressed, String? controller) $default,) {final _that = this;
  switch (_that) {
  case _DialPressPayload():
  return $default(_that.settings,_that.coordinates,_that.pressed,_that.controller);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> settings, Coordinates coordinates, bool pressed, String? controller)? $default,) {final _that = this;
  switch (_that) {
  case _DialPressPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.pressed,_that.controller);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DialPressPayload implements DialPressPayload {
  const _DialPressPayload({final Map<String, Object?> settings = const {
  }, required this.coordinates, this.pressed = false, this.controller}) : _settings = settings;

  factory _DialPressPayload.fromJson(Map<String, dynamic> json) => _$DialPressPayloadFromJson(json);

  final Map<String, Object?> _settings;

  @override
  @JsonKey()
  Map<String, Object?> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override final Coordinates coordinates;
  @override
  @JsonKey()
  final bool pressed;
  @override final String? controller;

  /// Create a copy of DialPressPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DialPressPayloadCopyWith<_DialPressPayload> get copyWith =>
      __$DialPressPayloadCopyWithImpl<_DialPressPayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DialPressPayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DialPressPayload &&
        const DeepCollectionEquality().equals(other._settings, _settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.pressed, pressed) || other.pressed == pressed) &&
        (identical(other.controller, controller) || other.controller == controller));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_settings), coordinates, pressed, controller);

  @override
  String toString() {
    return 'DialPressPayload(settings: $settings, coordinates: $coordinates, pressed: $pressed, controller: $controller)';
  }


}

/// @nodoc
abstract mixin class _$DialPressPayloadCopyWith<$Res> implements $DialPressPayloadCopyWith<$Res> {
  factory _$DialPressPayloadCopyWith(_DialPressPayload value,
      $Res Function(_DialPressPayload) _then) = __$DialPressPayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String, Object?> settings, Coordinates coordinates, bool pressed, String? controller
  });


  @override $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class __$DialPressPayloadCopyWithImpl<$Res>
    implements _$DialPressPayloadCopyWith<$Res> {
  __$DialPressPayloadCopyWithImpl(this._self, this._then);

  final _DialPressPayload _self;
  final $Res Function(_DialPressPayload) _then;

  /// Create a copy of DialPressPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? pressed = null, Object? controller = freezed,}) {
    return _then(_DialPressPayload(
      settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      pressed: null == pressed ? _self.pressed : pressed // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }

  /// Create a copy of DialPressPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// @nodoc
mixin _$DialRotatePayload {

  Map<String, Object?> get settings;

  Coordinates get coordinates;

  int get ticks;

  bool get pressed;

  String? get controller;

  /// Create a copy of DialRotatePayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DialRotatePayloadCopyWith<DialRotatePayload> get copyWith =>
      _$DialRotatePayloadCopyWithImpl<DialRotatePayload>(this as DialRotatePayload, _$identity);

  /// Serializes this DialRotatePayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DialRotatePayload &&
        const DeepCollectionEquality().equals(other.settings, settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.ticks, ticks) || other.ticks == ticks) &&
        (identical(other.pressed, pressed) || other.pressed == pressed) &&
        (identical(other.controller, controller) || other.controller == controller));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(settings), coordinates, ticks, pressed, controller);

  @override
  String toString() {
    return 'DialRotatePayload(settings: $settings, coordinates: $coordinates, ticks: $ticks, pressed: $pressed, controller: $controller)';
  }


}

/// @nodoc
abstract mixin class $DialRotatePayloadCopyWith<$Res> {
  factory $DialRotatePayloadCopyWith(DialRotatePayload value,
      $Res Function(DialRotatePayload) _then) = _$DialRotatePayloadCopyWithImpl;

  @useResult
  $Res call({
    Map<String, Object?> settings, Coordinates coordinates, int ticks, bool pressed, String? controller
  });


  $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class _$DialRotatePayloadCopyWithImpl<$Res>
    implements $DialRotatePayloadCopyWith<$Res> {
  _$DialRotatePayloadCopyWithImpl(this._self, this._then);

  final DialRotatePayload _self;
  final $Res Function(DialRotatePayload) _then;

  /// Create a copy of DialRotatePayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? ticks = null, Object? pressed = null, Object? controller = freezed,}) {
    return _then(_self.copyWith(
      settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      ticks: null == ticks ? _self.ticks : ticks // ignore: cast_nullable_to_non_nullable
      as int,
      pressed: null == pressed ? _self.pressed : pressed // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }

  /// Create a copy of DialRotatePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// Adds pattern-matching-related methods to [DialRotatePayload].
extension DialRotatePayloadPatterns on DialRotatePayload {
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

  TResult Function( _DialRotatePayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _DialRotatePayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DialRotatePayload value) $default,){
  final _that = this;
  switch (_that) {
  case _DialRotatePayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DialRotatePayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _DialRotatePayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int ticks, bool pressed, String? controller)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _DialRotatePayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.ticks,_that.pressed,_that.controller);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int ticks, bool pressed, String? controller) $default,) {final _that = this;
  switch (_that) {
  case _DialRotatePayload():
  return $default(_that.settings,_that.coordinates,_that.ticks,_that.pressed,_that.controller);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> settings, Coordinates coordinates, int ticks, bool pressed, String? controller)? $default,) {final _that = this;
  switch (_that) {
  case _DialRotatePayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.ticks,_that.pressed,_that.controller);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DialRotatePayload implements DialRotatePayload {
  const _DialRotatePayload({final Map<String, Object?> settings = const {
  }, required this.coordinates, required this.ticks, this.pressed = false, this.controller}) : _settings = settings;

  factory _DialRotatePayload.fromJson(Map<String, dynamic> json) => _$DialRotatePayloadFromJson(json);

  final Map<String, Object?> _settings;

  @override
  @JsonKey()
  Map<String, Object?> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override final Coordinates coordinates;
  @override final int ticks;
  @override
  @JsonKey()
  final bool pressed;
  @override final String? controller;

  /// Create a copy of DialRotatePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DialRotatePayloadCopyWith<_DialRotatePayload> get copyWith =>
      __$DialRotatePayloadCopyWithImpl<_DialRotatePayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DialRotatePayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DialRotatePayload &&
        const DeepCollectionEquality().equals(other._settings, _settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.ticks, ticks) || other.ticks == ticks) &&
        (identical(other.pressed, pressed) || other.pressed == pressed) &&
        (identical(other.controller, controller) || other.controller == controller));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_settings), coordinates, ticks, pressed, controller);

  @override
  String toString() {
    return 'DialRotatePayload(settings: $settings, coordinates: $coordinates, ticks: $ticks, pressed: $pressed, controller: $controller)';
  }


}

/// @nodoc
abstract mixin class _$DialRotatePayloadCopyWith<$Res> implements $DialRotatePayloadCopyWith<$Res> {
  factory _$DialRotatePayloadCopyWith(_DialRotatePayload value,
      $Res Function(_DialRotatePayload) _then) = __$DialRotatePayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String, Object?> settings, Coordinates coordinates, int ticks, bool pressed, String? controller
  });


  @override $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class __$DialRotatePayloadCopyWithImpl<$Res>
    implements _$DialRotatePayloadCopyWith<$Res> {
  __$DialRotatePayloadCopyWithImpl(this._self, this._then);

  final _DialRotatePayload _self;
  final $Res Function(_DialRotatePayload) _then;

  /// Create a copy of DialRotatePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? ticks = null, Object? pressed = null, Object? controller = freezed,}) {
    return _then(_DialRotatePayload(
      settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      ticks: null == ticks ? _self.ticks : ticks // ignore: cast_nullable_to_non_nullable
      as int,
      pressed: null == pressed ? _self.pressed : pressed // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }

  /// Create a copy of DialRotatePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// @nodoc
mixin _$TouchTapPayload {

  Map<String, Object?> get settings;

  Coordinates get coordinates;

  List<int> get tapPos;

  bool get hold;

  String? get controller;

  /// Create a copy of TouchTapPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouchTapPayloadCopyWith<TouchTapPayload> get copyWith =>
      _$TouchTapPayloadCopyWithImpl<TouchTapPayload>(this as TouchTapPayload, _$identity);

  /// Serializes this TouchTapPayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is TouchTapPayload &&
        const DeepCollectionEquality().equals(other.settings, settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        const DeepCollectionEquality().equals(other.tapPos, tapPos) &&
        (identical(other.hold, hold) || other.hold == hold) &&
        (identical(other.controller, controller) || other.controller == controller));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(settings), coordinates,
      const DeepCollectionEquality().hash(tapPos), hold, controller);

  @override
  String toString() {
    return 'TouchTapPayload(settings: $settings, coordinates: $coordinates, tapPos: $tapPos, hold: $hold, controller: $controller)';
  }


}

/// @nodoc
abstract mixin class $TouchTapPayloadCopyWith<$Res> {
  factory $TouchTapPayloadCopyWith(TouchTapPayload value,
      $Res Function(TouchTapPayload) _then) = _$TouchTapPayloadCopyWithImpl;

  @useResult
  $Res call({
    Map<String, Object?> settings, Coordinates coordinates, List<int> tapPos, bool hold, String? controller
  });


  $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class _$TouchTapPayloadCopyWithImpl<$Res>
    implements $TouchTapPayloadCopyWith<$Res> {
  _$TouchTapPayloadCopyWithImpl(this._self, this._then);

  final TouchTapPayload _self;
  final $Res Function(TouchTapPayload) _then;

  /// Create a copy of TouchTapPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? tapPos = null, Object? hold = null, Object? controller = freezed,}) {
    return _then(_self.copyWith(
      settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      tapPos: null == tapPos ? _self.tapPos : tapPos // ignore: cast_nullable_to_non_nullable
      as List<int>,
      hold: null == hold ? _self.hold : hold // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }

  /// Create a copy of TouchTapPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// Adds pattern-matching-related methods to [TouchTapPayload].
extension TouchTapPayloadPatterns on TouchTapPayload {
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

  TResult Function( _TouchTapPayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _TouchTapPayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TouchTapPayload value) $default,){
  final _that = this;
  switch (_that) {
  case _TouchTapPayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TouchTapPayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _TouchTapPayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, List<int> tapPos, bool hold, String? controller)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _TouchTapPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.tapPos,_that.hold,_that.controller);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, List<int> tapPos, bool hold, String? controller) $default,) {final _that = this;
  switch (_that) {
  case _TouchTapPayload():
  return $default(_that.settings,_that.coordinates,_that.tapPos,_that.hold,_that.controller);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> settings, Coordinates coordinates, List<int> tapPos, bool hold, String? controller)? $default,) {final _that = this;
  switch (_that) {
  case _TouchTapPayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.tapPos,_that.hold,_that.controller);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _TouchTapPayload implements TouchTapPayload {
  const _TouchTapPayload(
      {final Map<String, Object?> settings = const {}, required this.coordinates, required final List<
          int> tapPos, this.hold = false, this.controller})
      : _settings = settings,
        _tapPos = tapPos;

  factory _TouchTapPayload.fromJson(Map<String, dynamic> json) => _$TouchTapPayloadFromJson(json);

  final Map<String, Object?> _settings;

  @override
  @JsonKey()
  Map<String, Object?> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override final Coordinates coordinates;
  final List<int> _tapPos;

  @override List<int> get tapPos {
    if (_tapPos is EqualUnmodifiableListView) return _tapPos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tapPos);
  }

  @override
  @JsonKey()
  final bool hold;
  @override final String? controller;

  /// Create a copy of TouchTapPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TouchTapPayloadCopyWith<_TouchTapPayload> get copyWith =>
      __$TouchTapPayloadCopyWithImpl<_TouchTapPayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TouchTapPayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _TouchTapPayload &&
        const DeepCollectionEquality().equals(other._settings, _settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        const DeepCollectionEquality().equals(other._tapPos, _tapPos) &&
        (identical(other.hold, hold) || other.hold == hold) &&
        (identical(other.controller, controller) || other.controller == controller));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_settings), coordinates,
      const DeepCollectionEquality().hash(_tapPos), hold, controller);

  @override
  String toString() {
    return 'TouchTapPayload(settings: $settings, coordinates: $coordinates, tapPos: $tapPos, hold: $hold, controller: $controller)';
  }


}

/// @nodoc
abstract mixin class _$TouchTapPayloadCopyWith<$Res> implements $TouchTapPayloadCopyWith<$Res> {
  factory _$TouchTapPayloadCopyWith(_TouchTapPayload value,
      $Res Function(_TouchTapPayload) _then) = __$TouchTapPayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String, Object?> settings, Coordinates coordinates, List<int> tapPos, bool hold, String? controller
  });


  @override $CoordinatesCopyWith<$Res> get coordinates;

}

/// @nodoc
class __$TouchTapPayloadCopyWithImpl<$Res>
    implements _$TouchTapPayloadCopyWith<$Res> {
  __$TouchTapPayloadCopyWithImpl(this._self, this._then);

  final _TouchTapPayload _self;
  final $Res Function(_TouchTapPayload) _then;

  /// Create a copy of TouchTapPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? tapPos = null, Object? hold = null, Object? controller = freezed,}) {
    return _then(_TouchTapPayload(
      settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      tapPos: null == tapPos ? _self._tapPos : tapPos // ignore: cast_nullable_to_non_nullable
      as List<int>,
      hold: null == hold ? _self.hold : hold // ignore: cast_nullable_to_non_nullable
      as bool,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }

  /// Create a copy of TouchTapPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }
}


/// @nodoc
mixin _$ApplicationPayload {

  String get application;

  /// Create a copy of ApplicationPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplicationPayloadCopyWith<ApplicationPayload> get copyWith =>
      _$ApplicationPayloadCopyWithImpl<ApplicationPayload>(this as ApplicationPayload, _$identity);

  /// Serializes this ApplicationPayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ApplicationPayload &&
        (identical(other.application, application) || other.application == application));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, application);

  @override
  String toString() {
    return 'ApplicationPayload(application: $application)';
  }


}

/// @nodoc
abstract mixin class $ApplicationPayloadCopyWith<$Res> {
  factory $ApplicationPayloadCopyWith(ApplicationPayload value,
      $Res Function(ApplicationPayload) _then) = _$ApplicationPayloadCopyWithImpl;

  @useResult
  $Res call({
    String application
  });


}

/// @nodoc
class _$ApplicationPayloadCopyWithImpl<$Res>
    implements $ApplicationPayloadCopyWith<$Res> {
  _$ApplicationPayloadCopyWithImpl(this._self, this._then);

  final ApplicationPayload _self;
  final $Res Function(ApplicationPayload) _then;

  /// Create a copy of ApplicationPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? application = null,}) {
    return _then(_self.copyWith(
      application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }

}


/// Adds pattern-matching-related methods to [ApplicationPayload].
extension ApplicationPayloadPatterns on ApplicationPayload {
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

  TResult Function( _ApplicationPayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _ApplicationPayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationPayload value) $default,){
  final _that = this;
  switch (_that) {
  case _ApplicationPayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationPayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _ApplicationPayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String application)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _ApplicationPayload() when $default != null:
  return $default(_that.application);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String application) $default,) {final _that = this;
  switch (_that) {
  case _ApplicationPayload():
  return $default(_that.application);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String application)? $default,) {final _that = this;
  switch (_that) {
  case _ApplicationPayload() when $default != null:
  return $default(_that.application);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _ApplicationPayload implements ApplicationPayload {
  const _ApplicationPayload({required this.application});

  factory _ApplicationPayload.fromJson(Map<String, dynamic> json) => _$ApplicationPayloadFromJson(json);

  @override final String application;

  /// Create a copy of ApplicationPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ApplicationPayloadCopyWith<_ApplicationPayload> get copyWith =>
      __$ApplicationPayloadCopyWithImpl<_ApplicationPayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ApplicationPayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _ApplicationPayload &&
        (identical(other.application, application) || other.application == application));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, application);

  @override
  String toString() {
    return 'ApplicationPayload(application: $application)';
  }


}

/// @nodoc
abstract mixin class _$ApplicationPayloadCopyWith<$Res> implements $ApplicationPayloadCopyWith<$Res> {
  factory _$ApplicationPayloadCopyWith(_ApplicationPayload value,
      $Res Function(_ApplicationPayload) _then) = __$ApplicationPayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    String application
  });


}

/// @nodoc
class __$ApplicationPayloadCopyWithImpl<$Res>
    implements _$ApplicationPayloadCopyWith<$Res> {
  __$ApplicationPayloadCopyWithImpl(this._self, this._then);

  final _ApplicationPayload _self;
  final $Res Function(_ApplicationPayload) _then;

  /// Create a copy of ApplicationPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? application = null,}) {
    return _then(_ApplicationPayload(
      application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }


}


/// @nodoc
mixin _$TitleParametersDidChangePayload {

  Map<String, Object?> get settings;

  Coordinates get coordinates;

  int? get state;

  String? get controller;

  String get title;

  TitleParameters get titleParameters;

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TitleParametersDidChangePayloadCopyWith<TitleParametersDidChangePayload> get copyWith =>
      _$TitleParametersDidChangePayloadCopyWithImpl<TitleParametersDidChangePayload>(
          this as TitleParametersDidChangePayload, _$identity);

  /// Serializes this TitleParametersDidChangePayload to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is TitleParametersDidChangePayload &&
        const DeepCollectionEquality().equals(other.settings, settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.state, state) || other.state == state) &&
        (identical(other.controller, controller) || other.controller == controller) &&
        (identical(other.title, title) || other.title == title) &&
        (identical(other.titleParameters, titleParameters) || other.titleParameters == titleParameters));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          const DeepCollectionEquality().hash(settings),
          coordinates,
          state,
          controller,
          title,
          titleParameters);

  @override
  String toString() {
    return 'TitleParametersDidChangePayload(settings: $settings, coordinates: $coordinates, state: $state, controller: $controller, title: $title, titleParameters: $titleParameters)';
  }


}

/// @nodoc
abstract mixin class $TitleParametersDidChangePayloadCopyWith<$Res> {
  factory $TitleParametersDidChangePayloadCopyWith(TitleParametersDidChangePayload value,
      $Res Function(TitleParametersDidChangePayload) _then) = _$TitleParametersDidChangePayloadCopyWithImpl;

  @useResult
  $Res call({
    Map<String,
        Object?> settings, Coordinates coordinates, int? state, String? controller, String title, TitleParameters titleParameters
  });


  $CoordinatesCopyWith<$Res> get coordinates;

  $TitleParametersCopyWith<$Res> get titleParameters;

}

/// @nodoc
class _$TitleParametersDidChangePayloadCopyWithImpl<$Res>
    implements $TitleParametersDidChangePayloadCopyWith<$Res> {
  _$TitleParametersDidChangePayloadCopyWithImpl(this._self, this._then);

  final TitleParametersDidChangePayload _self;
  final $Res Function(TitleParametersDidChangePayload) _then;

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? state = freezed, Object? controller = freezed, Object? title = null, Object? titleParameters = null,}) {
    return _then(_self.copyWith(
      settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
      as int?,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
      title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
      as String,
      titleParameters: null == titleParameters
          ? _self.titleParameters
          : titleParameters // ignore: cast_nullable_to_non_nullable
      as TitleParameters,
    ));
  }

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TitleParametersCopyWith<$Res> get titleParameters {
    return $TitleParametersCopyWith<$Res>(_self.titleParameters, (value) {
      return _then(_self.copyWith(titleParameters: value));
    });
  }
}


/// Adds pattern-matching-related methods to [TitleParametersDidChangePayload].
extension TitleParametersDidChangePayloadPatterns on TitleParametersDidChangePayload {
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

  TResult Function( _TitleParametersDidChangePayload value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _TitleParametersDidChangePayload() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TitleParametersDidChangePayload value) $default,){
  final _that = this;
  switch (_that) {
  case _TitleParametersDidChangePayload():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TitleParametersDidChangePayload value)? $default,){
  final _that = this;
  switch (_that) {
  case _TitleParametersDidChangePayload() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int? state, String? controller, String title, TitleParameters titleParameters)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _TitleParametersDidChangePayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.state,_that.controller,_that.title,_that.titleParameters);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> settings, Coordinates coordinates, int? state, String? controller, String title, TitleParameters titleParameters) $default,) {final _that = this;
  switch (_that) {
  case _TitleParametersDidChangePayload():
  return $default(_that.settings,_that.coordinates,_that.state,_that.controller,_that.title,_that.titleParameters);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> settings, Coordinates coordinates, int? state, String? controller, String title, TitleParameters titleParameters)? $default,) {final _that = this;
  switch (_that) {
  case _TitleParametersDidChangePayload() when $default != null:
  return $default(_that.settings,_that.coordinates,_that.state,_that.controller,_that.title,_that.titleParameters);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _TitleParametersDidChangePayload implements TitleParametersDidChangePayload {
  const _TitleParametersDidChangePayload({final Map<String, Object?> settings = const {
  }, required this.coordinates, this.state, this.controller, this.title = '', required this.titleParameters})
      : _settings = settings;

  factory _TitleParametersDidChangePayload.fromJson(Map<String, dynamic> json) =>
      _$TitleParametersDidChangePayloadFromJson(json);

  final Map<String, Object?> _settings;

  @override
  @JsonKey()
  Map<String, Object?> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override final Coordinates coordinates;
  @override final int? state;
  @override final String? controller;
  @override
  @JsonKey()
  final String title;
  @override final TitleParameters titleParameters;

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TitleParametersDidChangePayloadCopyWith<_TitleParametersDidChangePayload> get copyWith =>
      __$TitleParametersDidChangePayloadCopyWithImpl<_TitleParametersDidChangePayload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TitleParametersDidChangePayloadToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _TitleParametersDidChangePayload &&
        const DeepCollectionEquality().equals(other._settings, _settings) &&
        (identical(other.coordinates, coordinates) || other.coordinates == coordinates) &&
        (identical(other.state, state) || other.state == state) &&
        (identical(other.controller, controller) || other.controller == controller) &&
        (identical(other.title, title) || other.title == title) &&
        (identical(other.titleParameters, titleParameters) || other.titleParameters == titleParameters));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          const DeepCollectionEquality().hash(_settings),
          coordinates,
          state,
          controller,
          title,
          titleParameters);

  @override
  String toString() {
    return 'TitleParametersDidChangePayload(settings: $settings, coordinates: $coordinates, state: $state, controller: $controller, title: $title, titleParameters: $titleParameters)';
  }


}

/// @nodoc
abstract mixin class _$TitleParametersDidChangePayloadCopyWith<$Res>
    implements $TitleParametersDidChangePayloadCopyWith<$Res> {
  factory _$TitleParametersDidChangePayloadCopyWith(_TitleParametersDidChangePayload value,
      $Res Function(_TitleParametersDidChangePayload) _then) = __$TitleParametersDidChangePayloadCopyWithImpl;

  @override
  @useResult
  $Res call({
    Map<String,
        Object?> settings, Coordinates coordinates, int? state, String? controller, String title, TitleParameters titleParameters
  });


  @override $CoordinatesCopyWith<$Res> get coordinates;

  @override $TitleParametersCopyWith<$Res> get titleParameters;

}

/// @nodoc
class __$TitleParametersDidChangePayloadCopyWithImpl<$Res>
    implements _$TitleParametersDidChangePayloadCopyWith<$Res> {
  __$TitleParametersDidChangePayloadCopyWithImpl(this._self, this._then);

  final _TitleParametersDidChangePayload _self;
  final $Res Function(_TitleParametersDidChangePayload) _then;

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? settings = null, Object? coordinates = null, Object? state = freezed, Object? controller = freezed, Object? title = null, Object? titleParameters = null,}) {
    return _then(_TitleParametersDidChangePayload(
      settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
      as Map<String, Object?>,
      coordinates: null == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
      as Coordinates,
      state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
      as int?,
      controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
      as String?,
      title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
      as String,
      titleParameters: null == titleParameters
          ? _self.titleParameters
          : titleParameters // ignore: cast_nullable_to_non_nullable
      as TitleParameters,
    ));
  }

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinatesCopyWith<$Res> get coordinates {
    return $CoordinatesCopyWith<$Res>(_self.coordinates, (value) {
      return _then(_self.copyWith(coordinates: value));
    });
  }

  /// Create a copy of TitleParametersDidChangePayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TitleParametersCopyWith<$Res> get titleParameters {
    return $TitleParametersCopyWith<$Res>(_self.titleParameters, (value) {
      return _then(_self.copyWith(titleParameters: value));
    });
  }
}


/// @nodoc
mixin _$TitleParameters {

  String get fontFamily;

  int get fontSize;

  String get fontStyle;

  bool get fontUnderline;

  bool get showTitle;

  String get titleAlignment;

  String get titleColor;

  /// Create a copy of TitleParameters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TitleParametersCopyWith<TitleParameters> get copyWith =>
      _$TitleParametersCopyWithImpl<TitleParameters>(this as TitleParameters, _$identity);

  /// Serializes this TitleParameters to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is TitleParameters &&
        (identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily) &&
        (identical(other.fontSize, fontSize) || other.fontSize == fontSize) &&
        (identical(other.fontStyle, fontStyle) || other.fontStyle == fontStyle) &&
        (identical(other.fontUnderline, fontUnderline) || other.fontUnderline == fontUnderline) &&
        (identical(other.showTitle, showTitle) || other.showTitle == showTitle) &&
        (identical(other.titleAlignment, titleAlignment) || other.titleAlignment == titleAlignment) &&
        (identical(other.titleColor, titleColor) || other.titleColor == titleColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          fontFamily,
          fontSize,
          fontStyle,
          fontUnderline,
          showTitle,
          titleAlignment,
          titleColor);

  @override
  String toString() {
    return 'TitleParameters(fontFamily: $fontFamily, fontSize: $fontSize, fontStyle: $fontStyle, fontUnderline: $fontUnderline, showTitle: $showTitle, titleAlignment: $titleAlignment, titleColor: $titleColor)';
  }


}

/// @nodoc
abstract mixin class $TitleParametersCopyWith<$Res> {
  factory $TitleParametersCopyWith(TitleParameters value,
      $Res Function(TitleParameters) _then) = _$TitleParametersCopyWithImpl;

  @useResult
  $Res call({
    String fontFamily, int fontSize, String fontStyle, bool fontUnderline, bool showTitle, String titleAlignment, String titleColor
  });


}

/// @nodoc
class _$TitleParametersCopyWithImpl<$Res>
    implements $TitleParametersCopyWith<$Res> {
  _$TitleParametersCopyWithImpl(this._self, this._then);

  final TitleParameters _self;
  final $Res Function(TitleParameters) _then;

  /// Create a copy of TitleParameters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? fontFamily = null, Object? fontSize = null, Object? fontStyle = null, Object? fontUnderline = null, Object? showTitle = null, Object? titleAlignment = null, Object? titleColor = null,}) {
    return _then(_self.copyWith(
      fontFamily: null == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
      as String,
      fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
      as int,
      fontStyle: null == fontStyle ? _self.fontStyle : fontStyle // ignore: cast_nullable_to_non_nullable
      as String,
      fontUnderline: null == fontUnderline
          ? _self.fontUnderline
          : fontUnderline // ignore: cast_nullable_to_non_nullable
      as bool,
      showTitle: null == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
      as bool,
      titleAlignment: null == titleAlignment
          ? _self.titleAlignment
          : titleAlignment // ignore: cast_nullable_to_non_nullable
      as String,
      titleColor: null == titleColor ? _self.titleColor : titleColor // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }

}


/// Adds pattern-matching-related methods to [TitleParameters].
extension TitleParametersPatterns on TitleParameters {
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

  TResult Function( _TitleParameters value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _TitleParameters() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TitleParameters value) $default,){
  final _that = this;
  switch (_that) {
  case _TitleParameters():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TitleParameters value)? $default,){
  final _that = this;
  switch (_that) {
  case _TitleParameters() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fontFamily, int fontSize, String fontStyle, bool fontUnderline, bool showTitle, String titleAlignment, String titleColor)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _TitleParameters() when $default != null:
  return $default(_that.fontFamily,_that.fontSize,_that.fontStyle,_that.fontUnderline,_that.showTitle,_that.titleAlignment,_that.titleColor);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fontFamily, int fontSize, String fontStyle, bool fontUnderline, bool showTitle, String titleAlignment, String titleColor) $default,) {final _that = this;
  switch (_that) {
  case _TitleParameters():
  return $default(_that.fontFamily,_that.fontSize,_that.fontStyle,_that.fontUnderline,_that.showTitle,_that.titleAlignment,_that.titleColor);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fontFamily, int fontSize, String fontStyle, bool fontUnderline, bool showTitle, String titleAlignment, String titleColor)? $default,) {final _that = this;
  switch (_that) {
  case _TitleParameters() when $default != null:
  return $default(_that.fontFamily,_that.fontSize,_that.fontStyle,_that.fontUnderline,_that.showTitle,_that.titleAlignment,_that.titleColor);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _TitleParameters implements TitleParameters {
  const _TitleParameters(
      {this.fontFamily = '', this.fontSize = 12, this.fontStyle = '', this.fontUnderline = false, this.showTitle = true, this.titleAlignment = 'middle', this.titleColor = '#ffffff'});

  factory _TitleParameters.fromJson(Map<String, dynamic> json) => _$TitleParametersFromJson(json);

  @override
  @JsonKey()
  final String fontFamily;
  @override
  @JsonKey()
  final int fontSize;
  @override
  @JsonKey()
  final String fontStyle;
  @override
  @JsonKey()
  final bool fontUnderline;
  @override
  @JsonKey()
  final bool showTitle;
  @override
  @JsonKey()
  final String titleAlignment;
  @override
  @JsonKey()
  final String titleColor;

  /// Create a copy of TitleParameters
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TitleParametersCopyWith<_TitleParameters> get copyWith =>
      __$TitleParametersCopyWithImpl<_TitleParameters>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TitleParametersToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _TitleParameters &&
        (identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily) &&
        (identical(other.fontSize, fontSize) || other.fontSize == fontSize) &&
        (identical(other.fontStyle, fontStyle) || other.fontStyle == fontStyle) &&
        (identical(other.fontUnderline, fontUnderline) || other.fontUnderline == fontUnderline) &&
        (identical(other.showTitle, showTitle) || other.showTitle == showTitle) &&
        (identical(other.titleAlignment, titleAlignment) || other.titleAlignment == titleAlignment) &&
        (identical(other.titleColor, titleColor) || other.titleColor == titleColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          fontFamily,
          fontSize,
          fontStyle,
          fontUnderline,
          showTitle,
          titleAlignment,
          titleColor);

  @override
  String toString() {
    return 'TitleParameters(fontFamily: $fontFamily, fontSize: $fontSize, fontStyle: $fontStyle, fontUnderline: $fontUnderline, showTitle: $showTitle, titleAlignment: $titleAlignment, titleColor: $titleColor)';
  }


}

/// @nodoc
abstract mixin class _$TitleParametersCopyWith<$Res> implements $TitleParametersCopyWith<$Res> {
  factory _$TitleParametersCopyWith(_TitleParameters value,
      $Res Function(_TitleParameters) _then) = __$TitleParametersCopyWithImpl;

  @override
  @useResult
  $Res call({
    String fontFamily, int fontSize, String fontStyle, bool fontUnderline, bool showTitle, String titleAlignment, String titleColor
  });


}

/// @nodoc
class __$TitleParametersCopyWithImpl<$Res>
    implements _$TitleParametersCopyWith<$Res> {
  __$TitleParametersCopyWithImpl(this._self, this._then);

  final _TitleParameters _self;
  final $Res Function(_TitleParameters) _then;

  /// Create a copy of TitleParameters
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? fontFamily = null, Object? fontSize = null, Object? fontStyle = null, Object? fontUnderline = null, Object? showTitle = null, Object? titleAlignment = null, Object? titleColor = null,}) {
    return _then(_TitleParameters(
      fontFamily: null == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
      as String,
      fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
      as int,
      fontStyle: null == fontStyle ? _self.fontStyle : fontStyle // ignore: cast_nullable_to_non_nullable
      as String,
      fontUnderline: null == fontUnderline
          ? _self.fontUnderline
          : fontUnderline // ignore: cast_nullable_to_non_nullable
      as bool,
      showTitle: null == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
      as bool,
      titleAlignment: null == titleAlignment
          ? _self.titleAlignment
          : titleAlignment // ignore: cast_nullable_to_non_nullable
      as String,
      titleColor: null == titleColor ? _self.titleColor : titleColor // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }


}

// dart format on

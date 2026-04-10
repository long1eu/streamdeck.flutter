// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConnectionInfo {

  int get port;

  String get uuid;

  String get registerEvent;

  DeviceInfo get info;

  /// Create a copy of ConnectionInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConnectionInfoCopyWith<ConnectionInfo> get copyWith =>
      _$ConnectionInfoCopyWithImpl<ConnectionInfo>(this as ConnectionInfo, _$identity);

  /// Serializes this ConnectionInfo to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ConnectionInfo &&
        (identical(other.port, port) || other.port == port) && (identical(other.uuid, uuid) || other.uuid == uuid) &&
        (identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent) &&
        (identical(other.info, info) || other.info == info));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, port, uuid, registerEvent, info);

  @override
  String toString() {
    return 'ConnectionInfo(port: $port, uuid: $uuid, registerEvent: $registerEvent, info: $info)';
  }


}

/// @nodoc
abstract mixin class $ConnectionInfoCopyWith<$Res> {
  factory $ConnectionInfoCopyWith(ConnectionInfo value,
      $Res Function(ConnectionInfo) _then) = _$ConnectionInfoCopyWithImpl;

  @useResult
  $Res call({
    int port, String uuid, String registerEvent, DeviceInfo info
  });


  $DeviceInfoCopyWith<$Res> get info;

}

/// @nodoc
class _$ConnectionInfoCopyWithImpl<$Res>
    implements $ConnectionInfoCopyWith<$Res> {
  _$ConnectionInfoCopyWithImpl(this._self, this._then);

  final ConnectionInfo _self;
  final $Res Function(ConnectionInfo) _then;

  /// Create a copy of ConnectionInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? port = null, Object? uuid = null, Object? registerEvent = null, Object? info = null,}) {
    return _then(_self.copyWith(
      port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
      as int,
      uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
      as String,
      registerEvent: null == registerEvent
          ? _self.registerEvent
          : registerEvent // ignore: cast_nullable_to_non_nullable
      as String,
      info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
      as DeviceInfo,
    ));
  }

  /// Create a copy of ConnectionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceInfoCopyWith<$Res> get info {
    return $DeviceInfoCopyWith<$Res>(_self.info, (value) {
      return _then(_self.copyWith(info: value));
    });
  }
}


/// Adds pattern-matching-related methods to [ConnectionInfo].
extension ConnectionInfoPatterns on ConnectionInfo {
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

  TResult Function( _ConnectionInfo value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _ConnectionInfo() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectionInfo value) $default,){
  final _that = this;
  switch (_that) {
  case _ConnectionInfo():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectionInfo value)? $default,){
  final _that = this;
  switch (_that) {
  case _ConnectionInfo() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int port, String uuid, String registerEvent, DeviceInfo info)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _ConnectionInfo() when $default != null:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int port, String uuid, String registerEvent, DeviceInfo info) $default,) {final _that = this;
  switch (_that) {
  case _ConnectionInfo():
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int port, String uuid, String registerEvent, DeviceInfo info)? $default,) {final _that = this;
  switch (_that) {
  case _ConnectionInfo() when $default != null:
  return $default(_that.port,_that.uuid,_that.registerEvent,_that.info);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _ConnectionInfo implements ConnectionInfo {
  const _ConnectionInfo({required this.port, required this.uuid, required this.registerEvent, required this.info});

  factory _ConnectionInfo.fromJson(Map<String, dynamic> json) => _$ConnectionInfoFromJson(json);

  @override final int port;
  @override final String uuid;
  @override final String registerEvent;
  @override final DeviceInfo info;

  /// Create a copy of ConnectionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ConnectionInfoCopyWith<_ConnectionInfo> get copyWith =>
      __$ConnectionInfoCopyWithImpl<_ConnectionInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ConnectionInfoToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _ConnectionInfo &&
        (identical(other.port, port) || other.port == port) && (identical(other.uuid, uuid) || other.uuid == uuid) &&
        (identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent) &&
        (identical(other.info, info) || other.info == info));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, port, uuid, registerEvent, info);

  @override
  String toString() {
    return 'ConnectionInfo(port: $port, uuid: $uuid, registerEvent: $registerEvent, info: $info)';
  }


}

/// @nodoc
abstract mixin class _$ConnectionInfoCopyWith<$Res> implements $ConnectionInfoCopyWith<$Res> {
  factory _$ConnectionInfoCopyWith(_ConnectionInfo value,
      $Res Function(_ConnectionInfo) _then) = __$ConnectionInfoCopyWithImpl;

  @override
  @useResult
  $Res call({
    int port, String uuid, String registerEvent, DeviceInfo info
  });


  @override $DeviceInfoCopyWith<$Res> get info;

}

/// @nodoc
class __$ConnectionInfoCopyWithImpl<$Res>
    implements _$ConnectionInfoCopyWith<$Res> {
  __$ConnectionInfoCopyWithImpl(this._self, this._then);

  final _ConnectionInfo _self;
  final $Res Function(_ConnectionInfo) _then;

  /// Create a copy of ConnectionInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? port = null, Object? uuid = null, Object? registerEvent = null, Object? info = null,}) {
    return _then(_ConnectionInfo(
      port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
      as int,
      uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
      as String,
      registerEvent: null == registerEvent
          ? _self.registerEvent
          : registerEvent // ignore: cast_nullable_to_non_nullable
      as String,
      info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
      as DeviceInfo,
    ));
  }

  /// Create a copy of ConnectionInfo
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
mixin _$DeviceInfo {

  DeviceApplication get application;

  DeviceColors get colors;

  double get devicePixelRatio;

  List<DeviceData> get devices;

  DevicePlugin get plugin;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceInfoCopyWith<DeviceInfo> get copyWith => _$DeviceInfoCopyWithImpl<DeviceInfo>(this as DeviceInfo, _$identity);

  /// Serializes this DeviceInfo to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceInfo &&
        (identical(other.application, application) || other.application == application) &&
        (identical(other.colors, colors) || other.colors == colors) &&
        (identical(other.devicePixelRatio, devicePixelRatio) || other.devicePixelRatio == devicePixelRatio) &&
        const DeepCollectionEquality().equals(other.devices, devices) &&
        (identical(other.plugin, plugin) || other.plugin == plugin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType, application, colors, devicePixelRatio, const DeepCollectionEquality().hash(devices), plugin);

  @override
  String toString() {
    return 'DeviceInfo(application: $application, colors: $colors, devicePixelRatio: $devicePixelRatio, devices: $devices, plugin: $plugin)';
  }


}

/// @nodoc
abstract mixin class $DeviceInfoCopyWith<$Res> {
  factory $DeviceInfoCopyWith(DeviceInfo value, $Res Function(DeviceInfo) _then) = _$DeviceInfoCopyWithImpl;

  @useResult
  $Res call({
    DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<
        DeviceData> devices, DevicePlugin plugin
  });


  $DeviceApplicationCopyWith<$Res> get application;

  $DeviceColorsCopyWith<$Res> get colors;

  $DevicePluginCopyWith<$Res> get plugin;

}

/// @nodoc
class _$DeviceInfoCopyWithImpl<$Res>
    implements $DeviceInfoCopyWith<$Res> {
  _$DeviceInfoCopyWithImpl(this._self, this._then);

  final DeviceInfo _self;
  final $Res Function(DeviceInfo) _then;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? application = null, Object? colors = null, Object? devicePixelRatio = null, Object? devices = null, Object? plugin = null,}) {
    return _then(_self.copyWith(
      application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
      as DeviceApplication,
      colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
      as DeviceColors,
      devicePixelRatio: null == devicePixelRatio
          ? _self.devicePixelRatio
          : devicePixelRatio // ignore: cast_nullable_to_non_nullable
      as double,
      devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
      as List<DeviceData>,
      plugin: null == plugin ? _self.plugin : plugin // ignore: cast_nullable_to_non_nullable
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
  }

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceColorsCopyWith<$Res> get colors {
    return $DeviceColorsCopyWith<$Res>(_self.colors, (value) {
      return _then(_self.copyWith(colors: value));
    });
  }

  /// Create a copy of DeviceInfo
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _DeviceInfo value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceInfo value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceInfo value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<DeviceData> devices, DevicePlugin plugin)? $default,{required TResult orElse(),}) {final _that = this;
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<DeviceData> devices, DevicePlugin plugin) $default,) {final _that = this;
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<DeviceData> devices, DevicePlugin plugin)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceInfo() when $default != null:
  return $default(_that.application,_that.colors,_that.devicePixelRatio,_that.devices,_that.plugin);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceInfo implements DeviceInfo {
  const _DeviceInfo(
      {required this.application, required this.colors, required this.devicePixelRatio, required final List<
          DeviceData> devices, required this.plugin}) : _devices = devices;

  factory _DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);

  @override final DeviceApplication application;
  @override final DeviceColors colors;
  @override final double devicePixelRatio;
  final List<DeviceData> _devices;

  @override List<DeviceData> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  @override final DevicePlugin plugin;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceInfoCopyWith<_DeviceInfo> get copyWith => __$DeviceInfoCopyWithImpl<_DeviceInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceInfoToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceInfo &&
        (identical(other.application, application) || other.application == application) &&
        (identical(other.colors, colors) || other.colors == colors) &&
        (identical(other.devicePixelRatio, devicePixelRatio) || other.devicePixelRatio == devicePixelRatio) &&
        const DeepCollectionEquality().equals(other._devices, _devices) &&
        (identical(other.plugin, plugin) || other.plugin == plugin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType, application, colors, devicePixelRatio, const DeepCollectionEquality().hash(_devices), plugin);

  @override
  String toString() {
    return 'DeviceInfo(application: $application, colors: $colors, devicePixelRatio: $devicePixelRatio, devices: $devices, plugin: $plugin)';
  }


}

/// @nodoc
abstract mixin class _$DeviceInfoCopyWith<$Res> implements $DeviceInfoCopyWith<$Res> {
  factory _$DeviceInfoCopyWith(_DeviceInfo value, $Res Function(_DeviceInfo) _then) = __$DeviceInfoCopyWithImpl;

  @override
  @useResult
  $Res call({
    DeviceApplication application, DeviceColors colors, double devicePixelRatio, List<
        DeviceData> devices, DevicePlugin plugin
  });


  @override $DeviceApplicationCopyWith<$Res> get application;

  @override $DeviceColorsCopyWith<$Res> get colors;

  @override $DevicePluginCopyWith<$Res> get plugin;

}

/// @nodoc
class __$DeviceInfoCopyWithImpl<$Res>
    implements _$DeviceInfoCopyWith<$Res> {
  __$DeviceInfoCopyWithImpl(this._self, this._then);

  final _DeviceInfo _self;
  final $Res Function(_DeviceInfo) _then;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? application = null, Object? colors = null, Object? devicePixelRatio = null, Object? devices = null, Object? plugin = null,}) {
    return _then(_DeviceInfo(
      application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
      as DeviceApplication,
      colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
      as DeviceColors,
      devicePixelRatio: null == devicePixelRatio
          ? _self.devicePixelRatio
          : devicePixelRatio // ignore: cast_nullable_to_non_nullable
      as double,
      devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
      as List<DeviceData>,
      plugin: null == plugin ? _self.plugin : plugin // ignore: cast_nullable_to_non_nullable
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
  }

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceColorsCopyWith<$Res> get colors {
    return $DeviceColorsCopyWith<$Res>(_self.colors, (value) {
      return _then(_self.copyWith(colors: value));
    });
  }

  /// Create a copy of DeviceInfo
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
mixin _$DeviceApplication {

  String get font;

  String get language;

  String get platform;

  String get platformVersion;

  String get version;

  /// Create a copy of DeviceApplication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceApplicationCopyWith<DeviceApplication> get copyWith =>
      _$DeviceApplicationCopyWithImpl<DeviceApplication>(this as DeviceApplication, _$identity);

  /// Serializes this DeviceApplication to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceApplication &&
        (identical(other.font, font) || other.font == font) &&
        (identical(other.language, language) || other.language == language) &&
        (identical(other.platform, platform) || other.platform == platform) &&
        (identical(other.platformVersion, platformVersion) || other.platformVersion == platformVersion) &&
        (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, font, language, platform, platformVersion, version);

  @override
  String toString() {
    return 'DeviceApplication(font: $font, language: $language, platform: $platform, platformVersion: $platformVersion, version: $version)';
  }


}

/// @nodoc
abstract mixin class $DeviceApplicationCopyWith<$Res> {
  factory $DeviceApplicationCopyWith(DeviceApplication value,
      $Res Function(DeviceApplication) _then) = _$DeviceApplicationCopyWithImpl;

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
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? font = null, Object? language = null, Object? platform = null, Object? platformVersion = null, Object? version = null,}) {
    return _then(_self.copyWith(
      font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
      as String,
      language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
      as String,
      platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
      as String,
      platformVersion: null == platformVersion
          ? _self.platformVersion
          : platformVersion // ignore: cast_nullable_to_non_nullable
      as String,
      version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _DeviceApplication value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceApplication value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceApplication value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String font, String language, String platform, String platformVersion, String version)? $default,{required TResult orElse(),}) {final _that = this;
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String font, String language, String platform, String platformVersion, String version) $default,) {final _that = this;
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String font, String language, String platform, String platformVersion, String version)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceApplication() when $default != null:
  return $default(_that.font,_that.language,_that.platform,_that.platformVersion,_that.version);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceApplication implements DeviceApplication {
  const _DeviceApplication(
      {required this.font, required this.language, required this.platform, required this.platformVersion, required this.version});

  factory _DeviceApplication.fromJson(Map<String, dynamic> json) => _$DeviceApplicationFromJson(json);

  @override final String font;
  @override final String language;
  @override final String platform;
  @override final String platformVersion;
  @override final String version;

  /// Create a copy of DeviceApplication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceApplicationCopyWith<_DeviceApplication> get copyWith =>
      __$DeviceApplicationCopyWithImpl<_DeviceApplication>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceApplicationToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceApplication &&
        (identical(other.font, font) || other.font == font) &&
        (identical(other.language, language) || other.language == language) &&
        (identical(other.platform, platform) || other.platform == platform) &&
        (identical(other.platformVersion, platformVersion) || other.platformVersion == platformVersion) &&
        (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, font, language, platform, platformVersion, version);

  @override
  String toString() {
    return 'DeviceApplication(font: $font, language: $language, platform: $platform, platformVersion: $platformVersion, version: $version)';
  }


}

/// @nodoc
abstract mixin class _$DeviceApplicationCopyWith<$Res> implements $DeviceApplicationCopyWith<$Res> {
  factory _$DeviceApplicationCopyWith(_DeviceApplication value,
      $Res Function(_DeviceApplication) _then) = __$DeviceApplicationCopyWithImpl;

  @override
  @useResult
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
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? font = null, Object? language = null, Object? platform = null, Object? platformVersion = null, Object? version = null,}) {
    return _then(_DeviceApplication(
      font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
      as String,
      language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
      as String,
      platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
      as String,
      platformVersion: null == platformVersion
          ? _self.platformVersion
          : platformVersion // ignore: cast_nullable_to_non_nullable
      as String,
      version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }


}


/// @nodoc
mixin _$DeviceColors {

  String? get buttonMouseOverBackgroundColor;

  String? get buttonPressedBackgroundColor;

  String? get buttonPressedBorderColor;

  String? get buttonPressedTextColor;

  String? get highlightColor;

  /// Create a copy of DeviceColors
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceColorsCopyWith<DeviceColors> get copyWith =>
      _$DeviceColorsCopyWithImpl<DeviceColors>(this as DeviceColors, _$identity);

  /// Serializes this DeviceColors to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceColors &&
        (identical(other.buttonMouseOverBackgroundColor, buttonMouseOverBackgroundColor) ||
            other.buttonMouseOverBackgroundColor == buttonMouseOverBackgroundColor) &&
        (identical(other.buttonPressedBackgroundColor, buttonPressedBackgroundColor) ||
            other.buttonPressedBackgroundColor == buttonPressedBackgroundColor) &&
        (identical(other.buttonPressedBorderColor, buttonPressedBorderColor) ||
            other.buttonPressedBorderColor == buttonPressedBorderColor) &&
        (identical(other.buttonPressedTextColor, buttonPressedTextColor) ||
            other.buttonPressedTextColor == buttonPressedTextColor) &&
        (identical(other.highlightColor, highlightColor) || other.highlightColor == highlightColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, buttonMouseOverBackgroundColor, buttonPressedBackgroundColor, buttonPressedBorderColor,
          buttonPressedTextColor, highlightColor);

  @override
  String toString() {
    return 'DeviceColors(buttonMouseOverBackgroundColor: $buttonMouseOverBackgroundColor, buttonPressedBackgroundColor: $buttonPressedBackgroundColor, buttonPressedBorderColor: $buttonPressedBorderColor, buttonPressedTextColor: $buttonPressedTextColor, highlightColor: $highlightColor)';
  }


}

/// @nodoc
abstract mixin class $DeviceColorsCopyWith<$Res> {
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
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? buttonMouseOverBackgroundColor = freezed, Object? buttonPressedBackgroundColor = freezed, Object? buttonPressedBorderColor = freezed, Object? buttonPressedTextColor = freezed, Object? highlightColor = freezed,}) {
    return _then(_self.copyWith(
      buttonMouseOverBackgroundColor: freezed == buttonMouseOverBackgroundColor
          ? _self.buttonMouseOverBackgroundColor
          : buttonMouseOverBackgroundColor // ignore: cast_nullable_to_non_nullable
      as String?,
      buttonPressedBackgroundColor: freezed == buttonPressedBackgroundColor
          ? _self.buttonPressedBackgroundColor
          : buttonPressedBackgroundColor // ignore: cast_nullable_to_non_nullable
      as String?,
      buttonPressedBorderColor: freezed == buttonPressedBorderColor
          ? _self.buttonPressedBorderColor
          : buttonPressedBorderColor // ignore: cast_nullable_to_non_nullable
      as String?,
      buttonPressedTextColor: freezed == buttonPressedTextColor
          ? _self.buttonPressedTextColor
          : buttonPressedTextColor // ignore: cast_nullable_to_non_nullable
      as String?,
      highlightColor: freezed == highlightColor
          ? _self.highlightColor
          : highlightColor // ignore: cast_nullable_to_non_nullable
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _DeviceColors value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceColors value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceColors value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor)? $default,{required TResult orElse(),}) {final _that = this;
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor) $default,) {final _that = this;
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceColors() when $default != null:
  return $default(_that.buttonMouseOverBackgroundColor,_that.buttonPressedBackgroundColor,_that.buttonPressedBorderColor,_that.buttonPressedTextColor,_that.highlightColor);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceColors implements DeviceColors {
  const _DeviceColors(
      {this.buttonMouseOverBackgroundColor, this.buttonPressedBackgroundColor, this.buttonPressedBorderColor, this.buttonPressedTextColor, this.highlightColor});

  factory _DeviceColors.fromJson(Map<String, dynamic> json) => _$DeviceColorsFromJson(json);

  @override final String? buttonMouseOverBackgroundColor;
  @override final String? buttonPressedBackgroundColor;
  @override final String? buttonPressedBorderColor;
  @override final String? buttonPressedTextColor;
  @override final String? highlightColor;

  /// Create a copy of DeviceColors
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceColorsCopyWith<_DeviceColors> get copyWith => __$DeviceColorsCopyWithImpl<_DeviceColors>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceColorsToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceColors &&
        (identical(other.buttonMouseOverBackgroundColor, buttonMouseOverBackgroundColor) ||
            other.buttonMouseOverBackgroundColor == buttonMouseOverBackgroundColor) &&
        (identical(other.buttonPressedBackgroundColor, buttonPressedBackgroundColor) ||
            other.buttonPressedBackgroundColor == buttonPressedBackgroundColor) &&
        (identical(other.buttonPressedBorderColor, buttonPressedBorderColor) ||
            other.buttonPressedBorderColor == buttonPressedBorderColor) &&
        (identical(other.buttonPressedTextColor, buttonPressedTextColor) ||
            other.buttonPressedTextColor == buttonPressedTextColor) &&
        (identical(other.highlightColor, highlightColor) || other.highlightColor == highlightColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, buttonMouseOverBackgroundColor, buttonPressedBackgroundColor, buttonPressedBorderColor,
          buttonPressedTextColor, highlightColor);

  @override
  String toString() {
    return 'DeviceColors(buttonMouseOverBackgroundColor: $buttonMouseOverBackgroundColor, buttonPressedBackgroundColor: $buttonPressedBackgroundColor, buttonPressedBorderColor: $buttonPressedBorderColor, buttonPressedTextColor: $buttonPressedTextColor, highlightColor: $highlightColor)';
  }


}

/// @nodoc
abstract mixin class _$DeviceColorsCopyWith<$Res> implements $DeviceColorsCopyWith<$Res> {
  factory _$DeviceColorsCopyWith(_DeviceColors value, $Res Function(_DeviceColors) _then) = __$DeviceColorsCopyWithImpl;

  @override
  @useResult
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
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? buttonMouseOverBackgroundColor = freezed, Object? buttonPressedBackgroundColor = freezed, Object? buttonPressedBorderColor = freezed, Object? buttonPressedTextColor = freezed, Object? highlightColor = freezed,}) {
    return _then(_DeviceColors(
      buttonMouseOverBackgroundColor: freezed == buttonMouseOverBackgroundColor
          ? _self.buttonMouseOverBackgroundColor
          : buttonMouseOverBackgroundColor // ignore: cast_nullable_to_non_nullable
      as String?,
      buttonPressedBackgroundColor: freezed == buttonPressedBackgroundColor
          ? _self.buttonPressedBackgroundColor
          : buttonPressedBackgroundColor // ignore: cast_nullable_to_non_nullable
      as String?,
      buttonPressedBorderColor: freezed == buttonPressedBorderColor
          ? _self.buttonPressedBorderColor
          : buttonPressedBorderColor // ignore: cast_nullable_to_non_nullable
      as String?,
      buttonPressedTextColor: freezed == buttonPressedTextColor
          ? _self.buttonPressedTextColor
          : buttonPressedTextColor // ignore: cast_nullable_to_non_nullable
      as String?,
      highlightColor: freezed == highlightColor
          ? _self.highlightColor
          : highlightColor // ignore: cast_nullable_to_non_nullable
      as String?,
    ));
  }


}


/// @nodoc
mixin _$DeviceData {

  String get id;

  String get name;

  DeviceSize get size;

  DeviceType get type;

  /// Create a copy of DeviceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceDataCopyWith<DeviceData> get copyWith => _$DeviceDataCopyWithImpl<DeviceData>(this as DeviceData, _$identity);

  /// Serializes this DeviceData to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DeviceData && (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.size, size) || other.size == size) && (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, size, type);

  @override
  String toString() {
    return 'DeviceData(id: $id, name: $name, size: $size, type: $type)';
  }


}

/// @nodoc
abstract mixin class $DeviceDataCopyWith<$Res> {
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
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? size = null, Object? type = null,}) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
      as String, name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
    as String, size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
    as DeviceSize, type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _DeviceData value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceData value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceData value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, String name, DeviceSize size, DeviceType type)? $default,{required TResult orElse(),}) {final _that = this;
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, String name, DeviceSize size, DeviceType type) $default,) {final _that = this;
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, String name, DeviceSize size, DeviceType type)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceData() when $default != null:
  return $default(_that.id,_that.name,_that.size,_that.type);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceData extends DeviceData {
  const _DeviceData({required this.id, required this.name, required this.size, required this.type}) : super._();

  factory _DeviceData.fromJson(Map<String, dynamic> json) => _$DeviceDataFromJson(json);

  @override final String id;
  @override final String name;
  @override final DeviceSize size;
  @override final DeviceType type;

  /// Create a copy of DeviceData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceDataCopyWith<_DeviceData> get copyWith => __$DeviceDataCopyWithImpl<_DeviceData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceDataToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _DeviceData && (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.size, size) || other.size == size) && (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, size, type);

  @override
  String toString() {
    return 'DeviceData(id: $id, name: $name, size: $size, type: $type)';
  }


}

/// @nodoc
abstract mixin class _$DeviceDataCopyWith<$Res> implements $DeviceDataCopyWith<$Res> {
  factory _$DeviceDataCopyWith(_DeviceData value, $Res Function(_DeviceData) _then) = __$DeviceDataCopyWithImpl;

  @override
  @useResult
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
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? id = null, Object? name = null, Object? size = null, Object? type = null,}) {
    return _then(_DeviceData(
      id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
      as String, name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
    as String, size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
    as DeviceSize, type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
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
mixin _$DevicePlugin {

  String get uuid;

  String get version;

  /// Create a copy of DevicePlugin
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DevicePluginCopyWith<DevicePlugin> get copyWith =>
      _$DevicePluginCopyWithImpl<DevicePlugin>(this as DevicePlugin, _$identity);

  /// Serializes this DevicePlugin to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DevicePlugin &&
        (identical(other.uuid, uuid) || other.uuid == uuid) &&
        (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, uuid, version);

  @override
  String toString() {
    return 'DevicePlugin(uuid: $uuid, version: $version)';
  }


}

/// @nodoc
abstract mixin class $DevicePluginCopyWith<$Res> {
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
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? uuid = null, Object? version = null,}) {
    return _then(_self.copyWith(
      uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
      as String, version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _DevicePlugin value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DevicePlugin value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DevicePlugin value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid, String version)? $default,{required TResult orElse(),}) {final _that = this;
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid, String version) $default,) {final _that = this;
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid, String version)? $default,) {final _that = this;
  switch (_that) {
  case _DevicePlugin() when $default != null:
  return $default(_that.uuid,_that.version);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DevicePlugin implements DevicePlugin {
  const _DevicePlugin({required this.uuid, required this.version});

  factory _DevicePlugin.fromJson(Map<String, dynamic> json) => _$DevicePluginFromJson(json);

  @override final String uuid;
  @override final String version;

  /// Create a copy of DevicePlugin
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DevicePluginCopyWith<_DevicePlugin> get copyWith => __$DevicePluginCopyWithImpl<_DevicePlugin>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DevicePluginToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DevicePlugin &&
        (identical(other.uuid, uuid) || other.uuid == uuid) &&
        (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, uuid, version);

  @override
  String toString() {
    return 'DevicePlugin(uuid: $uuid, version: $version)';
  }


}

/// @nodoc
abstract mixin class _$DevicePluginCopyWith<$Res> implements $DevicePluginCopyWith<$Res> {
  factory _$DevicePluginCopyWith(_DevicePlugin value, $Res Function(_DevicePlugin) _then) = __$DevicePluginCopyWithImpl;

  @override
  @useResult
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
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? uuid = null, Object? version = null,}) {
    return _then(_DevicePlugin(
      uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
      as String, version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
    as String,
    ));
  }


}


/// @nodoc
mixin _$DeviceSize {

  int get columns;

  int get rows;

  /// Create a copy of DeviceSize
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceSizeCopyWith<DeviceSize> get copyWith => _$DeviceSizeCopyWithImpl<DeviceSize>(this as DeviceSize, _$identity);

  /// Serializes this DeviceSize to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeviceSize &&
        (identical(other.columns, columns) || other.columns == columns) &&
        (identical(other.rows, rows) || other.rows == rows));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, columns, rows);

  @override
  String toString() {
    return 'DeviceSize(columns: $columns, rows: $rows)';
  }


}

/// @nodoc
abstract mixin class $DeviceSizeCopyWith<$Res> {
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
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? columns = null, Object? rows = null,}) {
    return _then(_self.copyWith(
      columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
      as int, rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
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

  @optionalTypeArgs TResult maybeMap

  <

  TResult

  extends

  Object?

  >

  (

  TResult Function( _DeviceSize value)? $default,{required TResult orElse(),}){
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceSize value) $default,){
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceSize value)? $default,){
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int columns, int rows)? $default,{required TResult orElse(),}) {final _that = this;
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int columns, int rows) $default,) {final _that = this;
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int columns, int rows)? $default,) {final _that = this;
  switch (_that) {
  case _DeviceSize() when $default != null:
  return $default(_that.columns,_that.rows);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _DeviceSize implements DeviceSize {
  const _DeviceSize({required this.columns, required this.rows});

  factory _DeviceSize.fromJson(Map<String, dynamic> json) => _$DeviceSizeFromJson(json);

  @override final int columns;
  @override final int rows;

  /// Create a copy of DeviceSize
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceSizeCopyWith<_DeviceSize> get copyWith => __$DeviceSizeCopyWithImpl<_DeviceSize>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceSizeToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _DeviceSize &&
        (identical(other.columns, columns) || other.columns == columns) &&
        (identical(other.rows, rows) || other.rows == rows));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, columns, rows);

  @override
  String toString() {
    return 'DeviceSize(columns: $columns, rows: $rows)';
  }


}

/// @nodoc
abstract mixin class _$DeviceSizeCopyWith<$Res> implements $DeviceSizeCopyWith<$Res> {
  factory _$DeviceSizeCopyWith(_DeviceSize value, $Res Function(_DeviceSize) _then) = __$DeviceSizeCopyWithImpl;

  @override
  @useResult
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
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? columns = null, Object? rows = null,}) {
    return _then(_DeviceSize(
      columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
      as int, rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
    as int,
    ));
  }


}

// dart format on

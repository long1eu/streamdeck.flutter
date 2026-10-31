// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'registration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegistrationParameters {

 int get port;/// The `-pluginUUID` argument: an opaque value for this launch that
/// identifies the plugin on the socket. Not the manifest's UUID, which is
/// in [RegistrationInfo.plugin].
 String get pluginUuid; String get registerEvent; RegistrationInfo get info;
/// Create a copy of RegistrationParameters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegistrationParametersCopyWith<RegistrationParameters> get copyWith => _$RegistrationParametersCopyWithImpl<RegistrationParameters>(this as RegistrationParameters, _$identity);

  /// Serializes this RegistrationParameters to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegistrationParameters&&(identical(other.port, port) || other.port == port)&&(identical(other.pluginUuid, pluginUuid) || other.pluginUuid == pluginUuid)&&(identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,port,pluginUuid,registerEvent,info);

@override
String toString() {
  return 'RegistrationParameters(port: $port, pluginUuid: $pluginUuid, registerEvent: $registerEvent, info: $info)';
}


}

/// @nodoc
abstract mixin class $RegistrationParametersCopyWith<$Res>  {
  factory $RegistrationParametersCopyWith(RegistrationParameters value, $Res Function(RegistrationParameters) _then) = _$RegistrationParametersCopyWithImpl;
@useResult
$Res call({
 int port, String pluginUuid, String registerEvent, RegistrationInfo info
});


$RegistrationInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$RegistrationParametersCopyWithImpl<$Res>
    implements $RegistrationParametersCopyWith<$Res> {
  _$RegistrationParametersCopyWithImpl(this._self, this._then);

  final RegistrationParameters _self;
  final $Res Function(RegistrationParameters) _then;

/// Create a copy of RegistrationParameters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? port = null,Object? pluginUuid = null,Object? registerEvent = null,Object? info = null,}) {
  return _then(_self.copyWith(
port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,pluginUuid: null == pluginUuid ? _self.pluginUuid : pluginUuid // ignore: cast_nullable_to_non_nullable
as String,registerEvent: null == registerEvent ? _self.registerEvent : registerEvent // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as RegistrationInfo,
  ));
}
/// Create a copy of RegistrationParameters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegistrationInfoCopyWith<$Res> get info {
  
  return $RegistrationInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegistrationParameters].
extension RegistrationParametersPatterns on RegistrationParameters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegistrationParameters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegistrationParameters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegistrationParameters value)  $default,){
final _that = this;
switch (_that) {
case _RegistrationParameters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegistrationParameters value)?  $default,){
final _that = this;
switch (_that) {
case _RegistrationParameters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int port,  String pluginUuid,  String registerEvent,  RegistrationInfo info)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegistrationParameters() when $default != null:
return $default(_that.port,_that.pluginUuid,_that.registerEvent,_that.info);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int port,  String pluginUuid,  String registerEvent,  RegistrationInfo info)  $default,) {final _that = this;
switch (_that) {
case _RegistrationParameters():
return $default(_that.port,_that.pluginUuid,_that.registerEvent,_that.info);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int port,  String pluginUuid,  String registerEvent,  RegistrationInfo info)?  $default,) {final _that = this;
switch (_that) {
case _RegistrationParameters() when $default != null:
return $default(_that.port,_that.pluginUuid,_that.registerEvent,_that.info);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegistrationParameters implements RegistrationParameters {
  const _RegistrationParameters({required this.port, required this.pluginUuid, required this.registerEvent, required this.info});
  factory _RegistrationParameters.fromJson(Map<String, dynamic> json) => _$RegistrationParametersFromJson(json);

@override final  int port;
/// The `-pluginUUID` argument: an opaque value for this launch that
/// identifies the plugin on the socket. Not the manifest's UUID, which is
/// in [RegistrationInfo.plugin].
@override final  String pluginUuid;
@override final  String registerEvent;
@override final  RegistrationInfo info;

/// Create a copy of RegistrationParameters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegistrationParametersCopyWith<_RegistrationParameters> get copyWith => __$RegistrationParametersCopyWithImpl<_RegistrationParameters>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegistrationParametersToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegistrationParameters&&(identical(other.port, port) || other.port == port)&&(identical(other.pluginUuid, pluginUuid) || other.pluginUuid == pluginUuid)&&(identical(other.registerEvent, registerEvent) || other.registerEvent == registerEvent)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,port,pluginUuid,registerEvent,info);

@override
String toString() {
  return 'RegistrationParameters(port: $port, pluginUuid: $pluginUuid, registerEvent: $registerEvent, info: $info)';
}


}

/// @nodoc
abstract mixin class _$RegistrationParametersCopyWith<$Res> implements $RegistrationParametersCopyWith<$Res> {
  factory _$RegistrationParametersCopyWith(_RegistrationParameters value, $Res Function(_RegistrationParameters) _then) = __$RegistrationParametersCopyWithImpl;
@override @useResult
$Res call({
 int port, String pluginUuid, String registerEvent, RegistrationInfo info
});


@override $RegistrationInfoCopyWith<$Res> get info;

}
/// @nodoc
class __$RegistrationParametersCopyWithImpl<$Res>
    implements _$RegistrationParametersCopyWith<$Res> {
  __$RegistrationParametersCopyWithImpl(this._self, this._then);

  final _RegistrationParameters _self;
  final $Res Function(_RegistrationParameters) _then;

/// Create a copy of RegistrationParameters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? port = null,Object? pluginUuid = null,Object? registerEvent = null,Object? info = null,}) {
  return _then(_RegistrationParameters(
port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,pluginUuid: null == pluginUuid ? _self.pluginUuid : pluginUuid // ignore: cast_nullable_to_non_nullable
as String,registerEvent: null == registerEvent ? _self.registerEvent : registerEvent // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as RegistrationInfo,
  ));
}

/// Create a copy of RegistrationParameters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegistrationInfoCopyWith<$Res> get info {
  
  return $RegistrationInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// @nodoc
mixin _$RegistrationInfo {

 ApplicationInfo get application; ThemeColors get colors; double get devicePixelRatio; List<DeviceInfo> get devices; PluginInfo get plugin;
/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegistrationInfoCopyWith<RegistrationInfo> get copyWith => _$RegistrationInfoCopyWithImpl<RegistrationInfo>(this as RegistrationInfo, _$identity);

  /// Serializes this RegistrationInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegistrationInfo&&(identical(other.application, application) || other.application == application)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.devicePixelRatio, devicePixelRatio) || other.devicePixelRatio == devicePixelRatio)&&const DeepCollectionEquality().equals(other.devices, devices)&&(identical(other.plugin, plugin) || other.plugin == plugin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,application,colors,devicePixelRatio,const DeepCollectionEquality().hash(devices),plugin);

@override
String toString() {
  return 'RegistrationInfo(application: $application, colors: $colors, devicePixelRatio: $devicePixelRatio, devices: $devices, plugin: $plugin)';
}


}

/// @nodoc
abstract mixin class $RegistrationInfoCopyWith<$Res>  {
  factory $RegistrationInfoCopyWith(RegistrationInfo value, $Res Function(RegistrationInfo) _then) = _$RegistrationInfoCopyWithImpl;
@useResult
$Res call({
 ApplicationInfo application, ThemeColors colors, double devicePixelRatio, List<DeviceInfo> devices, PluginInfo plugin
});


$ApplicationInfoCopyWith<$Res> get application;$ThemeColorsCopyWith<$Res> get colors;$PluginInfoCopyWith<$Res> get plugin;

}
/// @nodoc
class _$RegistrationInfoCopyWithImpl<$Res>
    implements $RegistrationInfoCopyWith<$Res> {
  _$RegistrationInfoCopyWithImpl(this._self, this._then);

  final RegistrationInfo _self;
  final $Res Function(RegistrationInfo) _then;

/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? application = null,Object? colors = null,Object? devicePixelRatio = null,Object? devices = null,Object? plugin = null,}) {
  return _then(_self.copyWith(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as ApplicationInfo,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as ThemeColors,devicePixelRatio: null == devicePixelRatio ? _self.devicePixelRatio : devicePixelRatio // ignore: cast_nullable_to_non_nullable
as double,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<DeviceInfo>,plugin: null == plugin ? _self.plugin : plugin // ignore: cast_nullable_to_non_nullable
as PluginInfo,
  ));
}
/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationInfoCopyWith<$Res> get application {
  
  return $ApplicationInfoCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThemeColorsCopyWith<$Res> get colors {
  
  return $ThemeColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PluginInfoCopyWith<$Res> get plugin {
  
  return $PluginInfoCopyWith<$Res>(_self.plugin, (value) {
    return _then(_self.copyWith(plugin: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegistrationInfo].
extension RegistrationInfoPatterns on RegistrationInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegistrationInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegistrationInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegistrationInfo value)  $default,){
final _that = this;
switch (_that) {
case _RegistrationInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegistrationInfo value)?  $default,){
final _that = this;
switch (_that) {
case _RegistrationInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApplicationInfo application,  ThemeColors colors,  double devicePixelRatio,  List<DeviceInfo> devices,  PluginInfo plugin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegistrationInfo() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApplicationInfo application,  ThemeColors colors,  double devicePixelRatio,  List<DeviceInfo> devices,  PluginInfo plugin)  $default,) {final _that = this;
switch (_that) {
case _RegistrationInfo():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApplicationInfo application,  ThemeColors colors,  double devicePixelRatio,  List<DeviceInfo> devices,  PluginInfo plugin)?  $default,) {final _that = this;
switch (_that) {
case _RegistrationInfo() when $default != null:
return $default(_that.application,_that.colors,_that.devicePixelRatio,_that.devices,_that.plugin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegistrationInfo implements RegistrationInfo {
  const _RegistrationInfo({required this.application, required this.colors, required this.devicePixelRatio, required final  List<DeviceInfo> devices, required this.plugin}): _devices = devices;
  factory _RegistrationInfo.fromJson(Map<String, dynamic> json) => _$RegistrationInfoFromJson(json);

@override final  ApplicationInfo application;
@override final  ThemeColors colors;
@override final  double devicePixelRatio;
 final  List<DeviceInfo> _devices;
@override List<DeviceInfo> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}

@override final  PluginInfo plugin;

/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegistrationInfoCopyWith<_RegistrationInfo> get copyWith => __$RegistrationInfoCopyWithImpl<_RegistrationInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegistrationInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegistrationInfo&&(identical(other.application, application) || other.application == application)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.devicePixelRatio, devicePixelRatio) || other.devicePixelRatio == devicePixelRatio)&&const DeepCollectionEquality().equals(other._devices, _devices)&&(identical(other.plugin, plugin) || other.plugin == plugin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,application,colors,devicePixelRatio,const DeepCollectionEquality().hash(_devices),plugin);

@override
String toString() {
  return 'RegistrationInfo(application: $application, colors: $colors, devicePixelRatio: $devicePixelRatio, devices: $devices, plugin: $plugin)';
}


}

/// @nodoc
abstract mixin class _$RegistrationInfoCopyWith<$Res> implements $RegistrationInfoCopyWith<$Res> {
  factory _$RegistrationInfoCopyWith(_RegistrationInfo value, $Res Function(_RegistrationInfo) _then) = __$RegistrationInfoCopyWithImpl;
@override @useResult
$Res call({
 ApplicationInfo application, ThemeColors colors, double devicePixelRatio, List<DeviceInfo> devices, PluginInfo plugin
});


@override $ApplicationInfoCopyWith<$Res> get application;@override $ThemeColorsCopyWith<$Res> get colors;@override $PluginInfoCopyWith<$Res> get plugin;

}
/// @nodoc
class __$RegistrationInfoCopyWithImpl<$Res>
    implements _$RegistrationInfoCopyWith<$Res> {
  __$RegistrationInfoCopyWithImpl(this._self, this._then);

  final _RegistrationInfo _self;
  final $Res Function(_RegistrationInfo) _then;

/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,Object? colors = null,Object? devicePixelRatio = null,Object? devices = null,Object? plugin = null,}) {
  return _then(_RegistrationInfo(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as ApplicationInfo,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as ThemeColors,devicePixelRatio: null == devicePixelRatio ? _self.devicePixelRatio : devicePixelRatio // ignore: cast_nullable_to_non_nullable
as double,devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<DeviceInfo>,plugin: null == plugin ? _self.plugin : plugin // ignore: cast_nullable_to_non_nullable
as PluginInfo,
  ));
}

/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationInfoCopyWith<$Res> get application {
  
  return $ApplicationInfoCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThemeColorsCopyWith<$Res> get colors {
  
  return $ThemeColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of RegistrationInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PluginInfoCopyWith<$Res> get plugin {
  
  return $PluginInfoCopyWith<$Res>(_self.plugin, (value) {
    return _then(_self.copyWith(plugin: value));
  });
}
}


/// @nodoc
mixin _$ApplicationInfo {

 String get font; String get language; String get platform; String get platformVersion; String get version;
/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationInfoCopyWith<ApplicationInfo> get copyWith => _$ApplicationInfoCopyWithImpl<ApplicationInfo>(this as ApplicationInfo, _$identity);

  /// Serializes this ApplicationInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationInfo&&(identical(other.font, font) || other.font == font)&&(identical(other.language, language) || other.language == language)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.platformVersion, platformVersion) || other.platformVersion == platformVersion)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,font,language,platform,platformVersion,version);

@override
String toString() {
  return 'ApplicationInfo(font: $font, language: $language, platform: $platform, platformVersion: $platformVersion, version: $version)';
}


}

/// @nodoc
abstract mixin class $ApplicationInfoCopyWith<$Res>  {
  factory $ApplicationInfoCopyWith(ApplicationInfo value, $Res Function(ApplicationInfo) _then) = _$ApplicationInfoCopyWithImpl;
@useResult
$Res call({
 String font, String language, String platform, String platformVersion, String version
});




}
/// @nodoc
class _$ApplicationInfoCopyWithImpl<$Res>
    implements $ApplicationInfoCopyWith<$Res> {
  _$ApplicationInfoCopyWithImpl(this._self, this._then);

  final ApplicationInfo _self;
  final $Res Function(ApplicationInfo) _then;

/// Create a copy of ApplicationInfo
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


/// Adds pattern-matching-related methods to [ApplicationInfo].
extension ApplicationInfoPatterns on ApplicationInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationInfo value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationInfo() when $default != null:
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
case _ApplicationInfo() when $default != null:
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
case _ApplicationInfo():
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
case _ApplicationInfo() when $default != null:
return $default(_that.font,_that.language,_that.platform,_that.platformVersion,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicationInfo implements ApplicationInfo {
  const _ApplicationInfo({required this.font, required this.language, required this.platform, required this.platformVersion, required this.version});
  factory _ApplicationInfo.fromJson(Map<String, dynamic> json) => _$ApplicationInfoFromJson(json);

@override final  String font;
@override final  String language;
@override final  String platform;
@override final  String platformVersion;
@override final  String version;

/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationInfoCopyWith<_ApplicationInfo> get copyWith => __$ApplicationInfoCopyWithImpl<_ApplicationInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicationInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationInfo&&(identical(other.font, font) || other.font == font)&&(identical(other.language, language) || other.language == language)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.platformVersion, platformVersion) || other.platformVersion == platformVersion)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,font,language,platform,platformVersion,version);

@override
String toString() {
  return 'ApplicationInfo(font: $font, language: $language, platform: $platform, platformVersion: $platformVersion, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ApplicationInfoCopyWith<$Res> implements $ApplicationInfoCopyWith<$Res> {
  factory _$ApplicationInfoCopyWith(_ApplicationInfo value, $Res Function(_ApplicationInfo) _then) = __$ApplicationInfoCopyWithImpl;
@override @useResult
$Res call({
 String font, String language, String platform, String platformVersion, String version
});




}
/// @nodoc
class __$ApplicationInfoCopyWithImpl<$Res>
    implements _$ApplicationInfoCopyWith<$Res> {
  __$ApplicationInfoCopyWithImpl(this._self, this._then);

  final _ApplicationInfo _self;
  final $Res Function(_ApplicationInfo) _then;

/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? font = null,Object? language = null,Object? platform = null,Object? platformVersion = null,Object? version = null,}) {
  return _then(_ApplicationInfo(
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
mixin _$ThemeColors {

 String? get buttonMouseOverBackgroundColor; String? get buttonPressedBackgroundColor; String? get buttonPressedBorderColor; String? get buttonPressedTextColor; String? get highlightColor;
/// Create a copy of ThemeColors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThemeColorsCopyWith<ThemeColors> get copyWith => _$ThemeColorsCopyWithImpl<ThemeColors>(this as ThemeColors, _$identity);

  /// Serializes this ThemeColors to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeColors&&(identical(other.buttonMouseOverBackgroundColor, buttonMouseOverBackgroundColor) || other.buttonMouseOverBackgroundColor == buttonMouseOverBackgroundColor)&&(identical(other.buttonPressedBackgroundColor, buttonPressedBackgroundColor) || other.buttonPressedBackgroundColor == buttonPressedBackgroundColor)&&(identical(other.buttonPressedBorderColor, buttonPressedBorderColor) || other.buttonPressedBorderColor == buttonPressedBorderColor)&&(identical(other.buttonPressedTextColor, buttonPressedTextColor) || other.buttonPressedTextColor == buttonPressedTextColor)&&(identical(other.highlightColor, highlightColor) || other.highlightColor == highlightColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buttonMouseOverBackgroundColor,buttonPressedBackgroundColor,buttonPressedBorderColor,buttonPressedTextColor,highlightColor);

@override
String toString() {
  return 'ThemeColors(buttonMouseOverBackgroundColor: $buttonMouseOverBackgroundColor, buttonPressedBackgroundColor: $buttonPressedBackgroundColor, buttonPressedBorderColor: $buttonPressedBorderColor, buttonPressedTextColor: $buttonPressedTextColor, highlightColor: $highlightColor)';
}


}

/// @nodoc
abstract mixin class $ThemeColorsCopyWith<$Res>  {
  factory $ThemeColorsCopyWith(ThemeColors value, $Res Function(ThemeColors) _then) = _$ThemeColorsCopyWithImpl;
@useResult
$Res call({
 String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor
});




}
/// @nodoc
class _$ThemeColorsCopyWithImpl<$Res>
    implements $ThemeColorsCopyWith<$Res> {
  _$ThemeColorsCopyWithImpl(this._self, this._then);

  final ThemeColors _self;
  final $Res Function(ThemeColors) _then;

/// Create a copy of ThemeColors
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


/// Adds pattern-matching-related methods to [ThemeColors].
extension ThemeColorsPatterns on ThemeColors {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThemeColors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThemeColors() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThemeColors value)  $default,){
final _that = this;
switch (_that) {
case _ThemeColors():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThemeColors value)?  $default,){
final _that = this;
switch (_that) {
case _ThemeColors() when $default != null:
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
case _ThemeColors() when $default != null:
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
case _ThemeColors():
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
case _ThemeColors() when $default != null:
return $default(_that.buttonMouseOverBackgroundColor,_that.buttonPressedBackgroundColor,_that.buttonPressedBorderColor,_that.buttonPressedTextColor,_that.highlightColor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThemeColors implements ThemeColors {
  const _ThemeColors({this.buttonMouseOverBackgroundColor, this.buttonPressedBackgroundColor, this.buttonPressedBorderColor, this.buttonPressedTextColor, this.highlightColor});
  factory _ThemeColors.fromJson(Map<String, dynamic> json) => _$ThemeColorsFromJson(json);

@override final  String? buttonMouseOverBackgroundColor;
@override final  String? buttonPressedBackgroundColor;
@override final  String? buttonPressedBorderColor;
@override final  String? buttonPressedTextColor;
@override final  String? highlightColor;

/// Create a copy of ThemeColors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThemeColorsCopyWith<_ThemeColors> get copyWith => __$ThemeColorsCopyWithImpl<_ThemeColors>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ThemeColorsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemeColors&&(identical(other.buttonMouseOverBackgroundColor, buttonMouseOverBackgroundColor) || other.buttonMouseOverBackgroundColor == buttonMouseOverBackgroundColor)&&(identical(other.buttonPressedBackgroundColor, buttonPressedBackgroundColor) || other.buttonPressedBackgroundColor == buttonPressedBackgroundColor)&&(identical(other.buttonPressedBorderColor, buttonPressedBorderColor) || other.buttonPressedBorderColor == buttonPressedBorderColor)&&(identical(other.buttonPressedTextColor, buttonPressedTextColor) || other.buttonPressedTextColor == buttonPressedTextColor)&&(identical(other.highlightColor, highlightColor) || other.highlightColor == highlightColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buttonMouseOverBackgroundColor,buttonPressedBackgroundColor,buttonPressedBorderColor,buttonPressedTextColor,highlightColor);

@override
String toString() {
  return 'ThemeColors(buttonMouseOverBackgroundColor: $buttonMouseOverBackgroundColor, buttonPressedBackgroundColor: $buttonPressedBackgroundColor, buttonPressedBorderColor: $buttonPressedBorderColor, buttonPressedTextColor: $buttonPressedTextColor, highlightColor: $highlightColor)';
}


}

/// @nodoc
abstract mixin class _$ThemeColorsCopyWith<$Res> implements $ThemeColorsCopyWith<$Res> {
  factory _$ThemeColorsCopyWith(_ThemeColors value, $Res Function(_ThemeColors) _then) = __$ThemeColorsCopyWithImpl;
@override @useResult
$Res call({
 String? buttonMouseOverBackgroundColor, String? buttonPressedBackgroundColor, String? buttonPressedBorderColor, String? buttonPressedTextColor, String? highlightColor
});




}
/// @nodoc
class __$ThemeColorsCopyWithImpl<$Res>
    implements _$ThemeColorsCopyWith<$Res> {
  __$ThemeColorsCopyWithImpl(this._self, this._then);

  final _ThemeColors _self;
  final $Res Function(_ThemeColors) _then;

/// Create a copy of ThemeColors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buttonMouseOverBackgroundColor = freezed,Object? buttonPressedBackgroundColor = freezed,Object? buttonPressedBorderColor = freezed,Object? buttonPressedTextColor = freezed,Object? highlightColor = freezed,}) {
  return _then(_ThemeColors(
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
mixin _$DeviceInfo {

 String get id; String get name; DeviceSize get size;// The Stream Deck app reports newer device types this enum predates
// (e.g. "MCP Actions", type 14). Decode unknowns to `unknown` so a single
// unrecognized device can't crash plugin startup in `fromArgs`.
@JsonKey(unknownEnumValue: DeviceType.unknown) DeviceType get type;
/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<DeviceInfo> get copyWith => _$DeviceInfoCopyWithImpl<DeviceInfo>(this as DeviceInfo, _$identity);

  /// Serializes this DeviceInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,size,type);

@override
String toString() {
  return 'DeviceInfo(id: $id, name: $name, size: $size, type: $type)';
}


}

/// @nodoc
abstract mixin class $DeviceInfoCopyWith<$Res>  {
  factory $DeviceInfoCopyWith(DeviceInfo value, $Res Function(DeviceInfo) _then) = _$DeviceInfoCopyWithImpl;
@useResult
$Res call({
 String id, String name, DeviceSize size,@JsonKey(unknownEnumValue: DeviceType.unknown) DeviceType type
});


$DeviceSizeCopyWith<$Res> get size;

}
/// @nodoc
class _$DeviceInfoCopyWithImpl<$Res>
    implements $DeviceInfoCopyWith<$Res> {
  _$DeviceInfoCopyWithImpl(this._self, this._then);

  final DeviceInfo _self;
  final $Res Function(DeviceInfo) _then;

/// Create a copy of DeviceInfo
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
/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSizeCopyWith<$Res> get size {
  
  return $DeviceSizeCopyWith<$Res>(_self.size, (value) {
    return _then(_self.copyWith(size: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DeviceSize size, @JsonKey(unknownEnumValue: DeviceType.unknown)  DeviceType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DeviceSize size, @JsonKey(unknownEnumValue: DeviceType.unknown)  DeviceType type)  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DeviceSize size, @JsonKey(unknownEnumValue: DeviceType.unknown)  DeviceType type)?  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceInfo extends DeviceInfo {
  const _DeviceInfo({required this.id, required this.name, required this.size, @JsonKey(unknownEnumValue: DeviceType.unknown) required this.type}): super._();
  factory _DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);

@override final  String id;
@override final  String name;
@override final  DeviceSize size;
// The Stream Deck app reports newer device types this enum predates
// (e.g. "MCP Actions", type 14). Decode unknowns to `unknown` so a single
// unrecognized device can't crash plugin startup in `fromArgs`.
@override@JsonKey(unknownEnumValue: DeviceType.unknown) final  DeviceType type;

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
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,size,type);

@override
String toString() {
  return 'DeviceInfo(id: $id, name: $name, size: $size, type: $type)';
}


}

/// @nodoc
abstract mixin class _$DeviceInfoCopyWith<$Res> implements $DeviceInfoCopyWith<$Res> {
  factory _$DeviceInfoCopyWith(_DeviceInfo value, $Res Function(_DeviceInfo) _then) = __$DeviceInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DeviceSize size,@JsonKey(unknownEnumValue: DeviceType.unknown) DeviceType type
});


@override $DeviceSizeCopyWith<$Res> get size;

}
/// @nodoc
class __$DeviceInfoCopyWithImpl<$Res>
    implements _$DeviceInfoCopyWith<$Res> {
  __$DeviceInfoCopyWithImpl(this._self, this._then);

  final _DeviceInfo _self;
  final $Res Function(_DeviceInfo) _then;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? size = null,Object? type = null,}) {
  return _then(_DeviceInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as DeviceSize,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DeviceType,
  ));
}

/// Create a copy of DeviceInfo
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
mixin _$PluginInfo {

 String get uuid; String get version;
/// Create a copy of PluginInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PluginInfoCopyWith<PluginInfo> get copyWith => _$PluginInfoCopyWithImpl<PluginInfo>(this as PluginInfo, _$identity);

  /// Serializes this PluginInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PluginInfo&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uuid,version);

@override
String toString() {
  return 'PluginInfo(uuid: $uuid, version: $version)';
}


}

/// @nodoc
abstract mixin class $PluginInfoCopyWith<$Res>  {
  factory $PluginInfoCopyWith(PluginInfo value, $Res Function(PluginInfo) _then) = _$PluginInfoCopyWithImpl;
@useResult
$Res call({
 String uuid, String version
});




}
/// @nodoc
class _$PluginInfoCopyWithImpl<$Res>
    implements $PluginInfoCopyWith<$Res> {
  _$PluginInfoCopyWithImpl(this._self, this._then);

  final PluginInfo _self;
  final $Res Function(PluginInfo) _then;

/// Create a copy of PluginInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? version = null,}) {
  return _then(_self.copyWith(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PluginInfo].
extension PluginInfoPatterns on PluginInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PluginInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PluginInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PluginInfo value)  $default,){
final _that = this;
switch (_that) {
case _PluginInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PluginInfo value)?  $default,){
final _that = this;
switch (_that) {
case _PluginInfo() when $default != null:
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
case _PluginInfo() when $default != null:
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
case _PluginInfo():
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
case _PluginInfo() when $default != null:
return $default(_that.uuid,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PluginInfo implements PluginInfo {
  const _PluginInfo({required this.uuid, required this.version});
  factory _PluginInfo.fromJson(Map<String, dynamic> json) => _$PluginInfoFromJson(json);

@override final  String uuid;
@override final  String version;

/// Create a copy of PluginInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PluginInfoCopyWith<_PluginInfo> get copyWith => __$PluginInfoCopyWithImpl<_PluginInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PluginInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PluginInfo&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uuid,version);

@override
String toString() {
  return 'PluginInfo(uuid: $uuid, version: $version)';
}


}

/// @nodoc
abstract mixin class _$PluginInfoCopyWith<$Res> implements $PluginInfoCopyWith<$Res> {
  factory _$PluginInfoCopyWith(_PluginInfo value, $Res Function(_PluginInfo) _then) = __$PluginInfoCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String version
});




}
/// @nodoc
class __$PluginInfoCopyWithImpl<$Res>
    implements _$PluginInfoCopyWith<$Res> {
  __$PluginInfoCopyWithImpl(this._self, this._then);

  final _PluginInfo _self;
  final $Res Function(_PluginInfo) _then;

/// Create a copy of PluginInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? version = null,}) {
  return _then(_PluginInfo(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DeviceSize {

 int get columns; int get rows;
/// Create a copy of DeviceSize
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceSizeCopyWith<DeviceSize> get copyWith => _$DeviceSizeCopyWithImpl<DeviceSize>(this as DeviceSize, _$identity);

  /// Serializes this DeviceSize to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceSize&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,columns,rows);

@override
String toString() {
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

class _DeviceSize implements DeviceSize {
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
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceSize&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,columns,rows);

@override
String toString() {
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

// dart format on

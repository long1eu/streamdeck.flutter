// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manifest.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Manifest {

@JsonKey(name: 'UUID') String? get uuid;@JsonKey(name: 'Author') String? get author;@JsonKey(name: 'CodePath') String? get codePath;@JsonKey(name: 'Description') String? get description;@JsonKey(name: 'Icon') String? get icon;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Version') String get version;@JsonKey(name: 'SDKVersion') int get sdkVersion;@JsonKey(name: 'OS') List<ManifestOs> get os;@JsonKey(name: 'Software') ManifestSoftware get software;@JsonKey(name: 'Actions') List<ManifestAction> get actions;@JsonKey(name: 'Category') String? get category;@JsonKey(name: 'CategoryIcon') String? get categoryIcon;@JsonKey(name: 'CodePathMac') String? get codePathMac;@JsonKey(name: 'CodePathWin') String? get codePathWin;@JsonKey(name: 'Profiles') List<ManifestProfile>? get profiles;@JsonKey(name: 'PropertyInspectorPath') String? get propertyInspectorPath;@JsonKey(name: 'DefaultWindowSize') List<int>? get defaultWindowSize;@JsonKey(name: 'URL') String? get url;@JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? get applicationsToMonitor;
/// Create a copy of Manifest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestCopyWith<Manifest> get copyWith => _$ManifestCopyWithImpl<Manifest>(this as Manifest, _$identity);

  /// Serializes this Manifest to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'Manifest(uuid: $uuid, author: $author, codePath: $codePath, description: $description, icon: $icon, name: $name, version: $version, sdkVersion: $sdkVersion, os: $os, software: $software, actions: $actions, category: $category, categoryIcon: $categoryIcon, codePathMac: $codePathMac, codePathWin: $codePathWin, profiles: $profiles, propertyInspectorPath: $propertyInspectorPath, defaultWindowSize: $defaultWindowSize, url: $url, applicationsToMonitor: $applicationsToMonitor)';
}


}

/// @nodoc
abstract mixin class $ManifestCopyWith<$Res>  {
  factory $ManifestCopyWith(Manifest value, $Res Function(Manifest) _then) = _$ManifestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'UUID') String? uuid,@JsonKey(name: 'Author') String? author,@JsonKey(name: 'CodePath') String? codePath,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Version') String version,@JsonKey(name: 'SDKVersion') int sdkVersion,@JsonKey(name: 'OS') List<ManifestOs> os,@JsonKey(name: 'Software') ManifestSoftware software,@JsonKey(name: 'Actions') List<ManifestAction> actions,@JsonKey(name: 'Category') String? category,@JsonKey(name: 'CategoryIcon') String? categoryIcon,@JsonKey(name: 'CodePathMac') String? codePathMac,@JsonKey(name: 'CodePathWin') String? codePathWin,@JsonKey(name: 'Profiles') List<ManifestProfile>? profiles,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'DefaultWindowSize') List<int>? defaultWindowSize,@JsonKey(name: 'URL') String? url,@JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? applicationsToMonitor
});


$ManifestSoftwareCopyWith<$Res> get software;$ManifestApplicationsToMonitorCopyWith<$Res>? get applicationsToMonitor;

}
/// @nodoc
class _$ManifestCopyWithImpl<$Res>
    implements $ManifestCopyWith<$Res> {
  _$ManifestCopyWithImpl(this._self, this._then);

  final Manifest _self;
  final $Res Function(Manifest) _then;

/// Create a copy of Manifest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? author = freezed,Object? codePath = freezed,Object? description = freezed,Object? icon = freezed,Object? name = freezed,Object? version = null,Object? sdkVersion = null,Object? os = null,Object? software = null,Object? actions = null,Object? category = freezed,Object? categoryIcon = freezed,Object? codePathMac = freezed,Object? codePathWin = freezed,Object? profiles = freezed,Object? propertyInspectorPath = freezed,Object? defaultWindowSize = freezed,Object? url = freezed,Object? applicationsToMonitor = freezed,}) {
  return _then(_self.copyWith(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,codePath: freezed == codePath ? _self.codePath : codePath // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,sdkVersion: null == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as int,os: null == os ? _self.os : os // ignore: cast_nullable_to_non_nullable
as List<ManifestOs>,software: null == software ? _self.software : software // ignore: cast_nullable_to_non_nullable
as ManifestSoftware,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<ManifestAction>,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,codePathMac: freezed == codePathMac ? _self.codePathMac : codePathMac // ignore: cast_nullable_to_non_nullable
as String?,codePathWin: freezed == codePathWin ? _self.codePathWin : codePathWin // ignore: cast_nullable_to_non_nullable
as String?,profiles: freezed == profiles ? _self.profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<ManifestProfile>?,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,defaultWindowSize: freezed == defaultWindowSize ? _self.defaultWindowSize : defaultWindowSize // ignore: cast_nullable_to_non_nullable
as List<int>?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,applicationsToMonitor: freezed == applicationsToMonitor ? _self.applicationsToMonitor : applicationsToMonitor // ignore: cast_nullable_to_non_nullable
as ManifestApplicationsToMonitor?,
  ));
}
/// Create a copy of Manifest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestSoftwareCopyWith<$Res> get software {
  
  return $ManifestSoftwareCopyWith<$Res>(_self.software, (value) {
    return _then(_self.copyWith(software: value));
  });
}/// Create a copy of Manifest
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


/// Adds pattern-matching-related methods to [Manifest].
extension ManifestPatterns on Manifest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Manifest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Manifest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Manifest value)  $default,){
final _that = this;
switch (_that) {
case _Manifest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Manifest value)?  $default,){
final _that = this;
switch (_that) {
case _Manifest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String? uuid, @JsonKey(name: 'Author')  String? author, @JsonKey(name: 'CodePath')  String? codePath, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Version')  String version, @JsonKey(name: 'SDKVersion')  int sdkVersion, @JsonKey(name: 'OS')  List<ManifestOs> os, @JsonKey(name: 'Software')  ManifestSoftware software, @JsonKey(name: 'Actions')  List<ManifestAction> actions, @JsonKey(name: 'Category')  String? category, @JsonKey(name: 'CategoryIcon')  String? categoryIcon, @JsonKey(name: 'CodePathMac')  String? codePathMac, @JsonKey(name: 'CodePathWin')  String? codePathWin, @JsonKey(name: 'Profiles')  List<ManifestProfile>? profiles, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize')  List<int>? defaultWindowSize, @JsonKey(name: 'URL')  String? url, @JsonKey(name: 'ApplicationsToMonitor')  ManifestApplicationsToMonitor? applicationsToMonitor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Manifest() when $default != null:
return $default(_that.uuid,_that.author,_that.codePath,_that.description,_that.icon,_that.name,_that.version,_that.sdkVersion,_that.os,_that.software,_that.actions,_that.category,_that.categoryIcon,_that.codePathMac,_that.codePathWin,_that.profiles,_that.propertyInspectorPath,_that.defaultWindowSize,_that.url,_that.applicationsToMonitor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String? uuid, @JsonKey(name: 'Author')  String? author, @JsonKey(name: 'CodePath')  String? codePath, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Version')  String version, @JsonKey(name: 'SDKVersion')  int sdkVersion, @JsonKey(name: 'OS')  List<ManifestOs> os, @JsonKey(name: 'Software')  ManifestSoftware software, @JsonKey(name: 'Actions')  List<ManifestAction> actions, @JsonKey(name: 'Category')  String? category, @JsonKey(name: 'CategoryIcon')  String? categoryIcon, @JsonKey(name: 'CodePathMac')  String? codePathMac, @JsonKey(name: 'CodePathWin')  String? codePathWin, @JsonKey(name: 'Profiles')  List<ManifestProfile>? profiles, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize')  List<int>? defaultWindowSize, @JsonKey(name: 'URL')  String? url, @JsonKey(name: 'ApplicationsToMonitor')  ManifestApplicationsToMonitor? applicationsToMonitor)  $default,) {final _that = this;
switch (_that) {
case _Manifest():
return $default(_that.uuid,_that.author,_that.codePath,_that.description,_that.icon,_that.name,_that.version,_that.sdkVersion,_that.os,_that.software,_that.actions,_that.category,_that.categoryIcon,_that.codePathMac,_that.codePathWin,_that.profiles,_that.propertyInspectorPath,_that.defaultWindowSize,_that.url,_that.applicationsToMonitor);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'UUID')  String? uuid, @JsonKey(name: 'Author')  String? author, @JsonKey(name: 'CodePath')  String? codePath, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Version')  String version, @JsonKey(name: 'SDKVersion')  int sdkVersion, @JsonKey(name: 'OS')  List<ManifestOs> os, @JsonKey(name: 'Software')  ManifestSoftware software, @JsonKey(name: 'Actions')  List<ManifestAction> actions, @JsonKey(name: 'Category')  String? category, @JsonKey(name: 'CategoryIcon')  String? categoryIcon, @JsonKey(name: 'CodePathMac')  String? codePathMac, @JsonKey(name: 'CodePathWin')  String? codePathWin, @JsonKey(name: 'Profiles')  List<ManifestProfile>? profiles, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize')  List<int>? defaultWindowSize, @JsonKey(name: 'URL')  String? url, @JsonKey(name: 'ApplicationsToMonitor')  ManifestApplicationsToMonitor? applicationsToMonitor)?  $default,) {final _that = this;
switch (_that) {
case _Manifest() when $default != null:
return $default(_that.uuid,_that.author,_that.codePath,_that.description,_that.icon,_that.name,_that.version,_that.sdkVersion,_that.os,_that.software,_that.actions,_that.category,_that.categoryIcon,_that.codePathMac,_that.codePathWin,_that.profiles,_that.propertyInspectorPath,_that.defaultWindowSize,_that.url,_that.applicationsToMonitor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Manifest implements Manifest {
  const _Manifest({@JsonKey(name: 'UUID') this.uuid, @JsonKey(name: 'Author') this.author, @JsonKey(name: 'CodePath') this.codePath, @JsonKey(name: 'Description') this.description, @JsonKey(name: 'Icon') this.icon, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Version') this.version = '0.0.0.1', @JsonKey(name: 'SDKVersion') this.sdkVersion = 1, @JsonKey(name: 'OS') final  List<ManifestOs> os = const <ManifestOs>[], @JsonKey(name: 'Software') this.software = const ManifestSoftware(minimumVersion: '4.9'), @JsonKey(name: 'Actions') final  List<ManifestAction> actions = const [], @JsonKey(name: 'Category') this.category, @JsonKey(name: 'CategoryIcon') this.categoryIcon, @JsonKey(name: 'CodePathMac') this.codePathMac, @JsonKey(name: 'CodePathWin') this.codePathWin, @JsonKey(name: 'Profiles') final  List<ManifestProfile>? profiles, @JsonKey(name: 'PropertyInspectorPath') this.propertyInspectorPath, @JsonKey(name: 'DefaultWindowSize') final  List<int>? defaultWindowSize, @JsonKey(name: 'URL') this.url, @JsonKey(name: 'ApplicationsToMonitor') this.applicationsToMonitor}): assert((codePath != null && codePath != "") || (codePathMac != null && codePathMac != "") || (codePathWin != null && codePathWin != ""), 'At least one code path must be specified'),assert(description != null && description != "", 'Description must be a non-empty string'),assert(icon != null && icon != "", 'Icon must be a PNG file'),assert(name != null && name != "", 'Name must be a non-empty string'),assert(sdkVersion > 0, 'SDK version must be greater than 0'),assert(os.length > 0, 'At least one OS must be specified'),assert(actions.length > 0, 'At least one action must be specified'),_os = os,_actions = actions,_profiles = profiles,_defaultWindowSize = defaultWindowSize;
  factory _Manifest.fromJson(Map<String, dynamic> json) => _$ManifestFromJson(json);

@override@JsonKey(name: 'UUID') final  String? uuid;
@override@JsonKey(name: 'Author') final  String? author;
@override@JsonKey(name: 'CodePath') final  String? codePath;
@override@JsonKey(name: 'Description') final  String? description;
@override@JsonKey(name: 'Icon') final  String? icon;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Version') final  String version;
@override@JsonKey(name: 'SDKVersion') final  int sdkVersion;
 final  List<ManifestOs> _os;
@override@JsonKey(name: 'OS') List<ManifestOs> get os {
  if (_os is EqualUnmodifiableListView) return _os;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_os);
}

@override@JsonKey(name: 'Software') final  ManifestSoftware software;
 final  List<ManifestAction> _actions;
@override@JsonKey(name: 'Actions') List<ManifestAction> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}

@override@JsonKey(name: 'Category') final  String? category;
@override@JsonKey(name: 'CategoryIcon') final  String? categoryIcon;
@override@JsonKey(name: 'CodePathMac') final  String? codePathMac;
@override@JsonKey(name: 'CodePathWin') final  String? codePathWin;
 final  List<ManifestProfile>? _profiles;
@override@JsonKey(name: 'Profiles') List<ManifestProfile>? get profiles {
  final value = _profiles;
  if (value == null) return null;
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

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

/// Create a copy of Manifest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestCopyWith<_Manifest> get copyWith => __$ManifestCopyWithImpl<_Manifest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestToJson(this, );
}



@override
String toString() {
  return 'Manifest(uuid: $uuid, author: $author, codePath: $codePath, description: $description, icon: $icon, name: $name, version: $version, sdkVersion: $sdkVersion, os: $os, software: $software, actions: $actions, category: $category, categoryIcon: $categoryIcon, codePathMac: $codePathMac, codePathWin: $codePathWin, profiles: $profiles, propertyInspectorPath: $propertyInspectorPath, defaultWindowSize: $defaultWindowSize, url: $url, applicationsToMonitor: $applicationsToMonitor)';
}


}

/// @nodoc
abstract mixin class _$ManifestCopyWith<$Res> implements $ManifestCopyWith<$Res> {
  factory _$ManifestCopyWith(_Manifest value, $Res Function(_Manifest) _then) = __$ManifestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'UUID') String? uuid,@JsonKey(name: 'Author') String? author,@JsonKey(name: 'CodePath') String? codePath,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Version') String version,@JsonKey(name: 'SDKVersion') int sdkVersion,@JsonKey(name: 'OS') List<ManifestOs> os,@JsonKey(name: 'Software') ManifestSoftware software,@JsonKey(name: 'Actions') List<ManifestAction> actions,@JsonKey(name: 'Category') String? category,@JsonKey(name: 'CategoryIcon') String? categoryIcon,@JsonKey(name: 'CodePathMac') String? codePathMac,@JsonKey(name: 'CodePathWin') String? codePathWin,@JsonKey(name: 'Profiles') List<ManifestProfile>? profiles,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'DefaultWindowSize') List<int>? defaultWindowSize,@JsonKey(name: 'URL') String? url,@JsonKey(name: 'ApplicationsToMonitor') ManifestApplicationsToMonitor? applicationsToMonitor
});


@override $ManifestSoftwareCopyWith<$Res> get software;@override $ManifestApplicationsToMonitorCopyWith<$Res>? get applicationsToMonitor;

}
/// @nodoc
class __$ManifestCopyWithImpl<$Res>
    implements _$ManifestCopyWith<$Res> {
  __$ManifestCopyWithImpl(this._self, this._then);

  final _Manifest _self;
  final $Res Function(_Manifest) _then;

/// Create a copy of Manifest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? author = freezed,Object? codePath = freezed,Object? description = freezed,Object? icon = freezed,Object? name = freezed,Object? version = null,Object? sdkVersion = null,Object? os = null,Object? software = null,Object? actions = null,Object? category = freezed,Object? categoryIcon = freezed,Object? codePathMac = freezed,Object? codePathWin = freezed,Object? profiles = freezed,Object? propertyInspectorPath = freezed,Object? defaultWindowSize = freezed,Object? url = freezed,Object? applicationsToMonitor = freezed,}) {
  return _then(_Manifest(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,codePath: freezed == codePath ? _self.codePath : codePath // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,sdkVersion: null == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as int,os: null == os ? _self._os : os // ignore: cast_nullable_to_non_nullable
as List<ManifestOs>,software: null == software ? _self.software : software // ignore: cast_nullable_to_non_nullable
as ManifestSoftware,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<ManifestAction>,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,codePathMac: freezed == codePathMac ? _self.codePathMac : codePathMac // ignore: cast_nullable_to_non_nullable
as String?,codePathWin: freezed == codePathWin ? _self.codePathWin : codePathWin // ignore: cast_nullable_to_non_nullable
as String?,profiles: freezed == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<ManifestProfile>?,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,defaultWindowSize: freezed == defaultWindowSize ? _self._defaultWindowSize : defaultWindowSize // ignore: cast_nullable_to_non_nullable
as List<int>?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,applicationsToMonitor: freezed == applicationsToMonitor ? _self.applicationsToMonitor : applicationsToMonitor // ignore: cast_nullable_to_non_nullable
as ManifestApplicationsToMonitor?,
  ));
}

/// Create a copy of Manifest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManifestSoftwareCopyWith<$Res> get software {
  
  return $ManifestSoftwareCopyWith<$Res>(_self.software, (value) {
    return _then(_self.copyWith(software: value));
  });
}/// Create a copy of Manifest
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
mixin _$ManifestOs {

@JsonKey(name: 'Platform') ManifestPlatform get platform;@JsonKey(name: 'MinimumVersion') String get minimumVersion;
/// Create a copy of ManifestOs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestOsCopyWith<ManifestOs> get copyWith => _$ManifestOsCopyWithImpl<ManifestOs>(this as ManifestOs, _$identity);

  /// Serializes this ManifestOs to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ManifestOs(platform: $platform, minimumVersion: $minimumVersion)';
}


}

/// @nodoc
abstract mixin class $ManifestOsCopyWith<$Res>  {
  factory $ManifestOsCopyWith(ManifestOs value, $Res Function(ManifestOs) _then) = _$ManifestOsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Platform') ManifestPlatform platform,@JsonKey(name: 'MinimumVersion') String minimumVersion
});




}
/// @nodoc
class _$ManifestOsCopyWithImpl<$Res>
    implements $ManifestOsCopyWith<$Res> {
  _$ManifestOsCopyWithImpl(this._self, this._then);

  final ManifestOs _self;
  final $Res Function(ManifestOs) _then;

/// Create a copy of ManifestOs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,Object? minimumVersion = null,}) {
  return _then(_self.copyWith(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as ManifestPlatform,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestOs].
extension ManifestOsPatterns on ManifestOs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestOs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestOs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestOs value)  $default,){
final _that = this;
switch (_that) {
case _ManifestOs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestOs value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestOs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Platform')  ManifestPlatform platform, @JsonKey(name: 'MinimumVersion')  String minimumVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestOs() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Platform')  ManifestPlatform platform, @JsonKey(name: 'MinimumVersion')  String minimumVersion)  $default,) {final _that = this;
switch (_that) {
case _ManifestOs():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Platform')  ManifestPlatform platform, @JsonKey(name: 'MinimumVersion')  String minimumVersion)?  $default,) {final _that = this;
switch (_that) {
case _ManifestOs() when $default != null:
return $default(_that.platform,_that.minimumVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestOs implements ManifestOs {
  const _ManifestOs({@JsonKey(name: 'Platform') this.platform = ManifestPlatform.mac, @JsonKey(name: 'MinimumVersion') this.minimumVersion = '10.15'});
  factory _ManifestOs.fromJson(Map<String, dynamic> json) => _$ManifestOsFromJson(json);

@override@JsonKey(name: 'Platform') final  ManifestPlatform platform;
@override@JsonKey(name: 'MinimumVersion') final  String minimumVersion;

/// Create a copy of ManifestOs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestOsCopyWith<_ManifestOs> get copyWith => __$ManifestOsCopyWithImpl<_ManifestOs>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestOsToJson(this, );
}



@override
String toString() {
  return 'ManifestOs(platform: $platform, minimumVersion: $minimumVersion)';
}


}

/// @nodoc
abstract mixin class _$ManifestOsCopyWith<$Res> implements $ManifestOsCopyWith<$Res> {
  factory _$ManifestOsCopyWith(_ManifestOs value, $Res Function(_ManifestOs) _then) = __$ManifestOsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Platform') ManifestPlatform platform,@JsonKey(name: 'MinimumVersion') String minimumVersion
});




}
/// @nodoc
class __$ManifestOsCopyWithImpl<$Res>
    implements _$ManifestOsCopyWith<$Res> {
  __$ManifestOsCopyWithImpl(this._self, this._then);

  final _ManifestOs _self;
  final $Res Function(_ManifestOs) _then;

/// Create a copy of ManifestOs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,Object? minimumVersion = null,}) {
  return _then(_ManifestOs(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as ManifestPlatform,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ManifestSoftware {

@JsonKey(name: 'MinimumVersion') String? get minimumVersion;
/// Create a copy of ManifestSoftware
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestSoftwareCopyWith<ManifestSoftware> get copyWith => _$ManifestSoftwareCopyWithImpl<ManifestSoftware>(this as ManifestSoftware, _$identity);

  /// Serializes this ManifestSoftware to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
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

class _ManifestSoftware implements ManifestSoftware {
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
String toString() {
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
mixin _$ManifestAction {

@JsonKey(name: 'UUID') String? get uuid;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Icon') String? get icon;@JsonKey(name: 'States') List<ManifestActionState> get states;@JsonKey(name: 'PropertyInspectorPath') String? get propertyInspectorPath;@JsonKey(name: 'SupportedInMultiActions') bool get supportedInMultiActions;@JsonKey(name: 'Tooltip') String? get tooltip;@JsonKey(name: 'DisableCaching') bool get disableCaching;@JsonKey(name: 'DisableAutomaticStates') bool get disableAutomaticStates;@JsonKey(name: 'VisibleInActionsList') bool get visibleInActionsList;@JsonKey(name: 'UserTitleEnabled') bool get userTitleEnabled;@JsonKey(name: 'Controllers') List<ManifestController> get controllers;@JsonKey(name: 'Encoder') ManifestEncoder? get encoder;
/// Create a copy of ManifestAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestActionCopyWith<ManifestAction> get copyWith => _$ManifestActionCopyWithImpl<ManifestAction>(this as ManifestAction, _$identity);

  /// Serializes this ManifestAction to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ManifestAction(uuid: $uuid, name: $name, icon: $icon, states: $states, propertyInspectorPath: $propertyInspectorPath, supportedInMultiActions: $supportedInMultiActions, tooltip: $tooltip, disableCaching: $disableCaching, disableAutomaticStates: $disableAutomaticStates, visibleInActionsList: $visibleInActionsList, userTitleEnabled: $userTitleEnabled, controllers: $controllers, encoder: $encoder)';
}


}

/// @nodoc
abstract mixin class $ManifestActionCopyWith<$Res>  {
  factory $ManifestActionCopyWith(ManifestAction value, $Res Function(ManifestAction) _then) = _$ManifestActionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'UUID') String? uuid,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'States') List<ManifestActionState> states,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'SupportedInMultiActions') bool supportedInMultiActions,@JsonKey(name: 'Tooltip') String? tooltip,@JsonKey(name: 'DisableCaching') bool disableCaching,@JsonKey(name: 'DisableAutomaticStates') bool disableAutomaticStates,@JsonKey(name: 'VisibleInActionsList') bool visibleInActionsList,@JsonKey(name: 'UserTitleEnabled') bool userTitleEnabled,@JsonKey(name: 'Controllers') List<ManifestController> controllers,@JsonKey(name: 'Encoder') ManifestEncoder? encoder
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
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = freezed,Object? icon = freezed,Object? states = null,Object? propertyInspectorPath = freezed,Object? supportedInMultiActions = null,Object? tooltip = freezed,Object? disableCaching = null,Object? disableAutomaticStates = null,Object? visibleInActionsList = null,Object? userTitleEnabled = null,Object? controllers = null,Object? encoder = freezed,}) {
  return _then(_self.copyWith(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,states: null == states ? _self.states : states // ignore: cast_nullable_to_non_nullable
as List<ManifestActionState>,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,supportedInMultiActions: null == supportedInMultiActions ? _self.supportedInMultiActions : supportedInMultiActions // ignore: cast_nullable_to_non_nullable
as bool,tooltip: freezed == tooltip ? _self.tooltip : tooltip // ignore: cast_nullable_to_non_nullable
as String?,disableCaching: null == disableCaching ? _self.disableCaching : disableCaching // ignore: cast_nullable_to_non_nullable
as bool,disableAutomaticStates: null == disableAutomaticStates ? _self.disableAutomaticStates : disableAutomaticStates // ignore: cast_nullable_to_non_nullable
as bool,visibleInActionsList: null == visibleInActionsList ? _self.visibleInActionsList : visibleInActionsList // ignore: cast_nullable_to_non_nullable
as bool,userTitleEnabled: null == userTitleEnabled ? _self.userTitleEnabled : userTitleEnabled // ignore: cast_nullable_to_non_nullable
as bool,controllers: null == controllers ? _self.controllers : controllers // ignore: cast_nullable_to_non_nullable
as List<ManifestController>,encoder: freezed == encoder ? _self.encoder : encoder // ignore: cast_nullable_to_non_nullable
as ManifestEncoder?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String? uuid, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'States')  List<ManifestActionState> states, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions')  bool supportedInMultiActions, @JsonKey(name: 'Tooltip')  String? tooltip, @JsonKey(name: 'DisableCaching')  bool disableCaching, @JsonKey(name: 'DisableAutomaticStates')  bool disableAutomaticStates, @JsonKey(name: 'VisibleInActionsList')  bool visibleInActionsList, @JsonKey(name: 'UserTitleEnabled')  bool userTitleEnabled, @JsonKey(name: 'Controllers')  List<ManifestController> controllers, @JsonKey(name: 'Encoder')  ManifestEncoder? encoder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestAction() when $default != null:
return $default(_that.uuid,_that.name,_that.icon,_that.states,_that.propertyInspectorPath,_that.supportedInMultiActions,_that.tooltip,_that.disableCaching,_that.disableAutomaticStates,_that.visibleInActionsList,_that.userTitleEnabled,_that.controllers,_that.encoder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'UUID')  String? uuid, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'States')  List<ManifestActionState> states, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions')  bool supportedInMultiActions, @JsonKey(name: 'Tooltip')  String? tooltip, @JsonKey(name: 'DisableCaching')  bool disableCaching, @JsonKey(name: 'DisableAutomaticStates')  bool disableAutomaticStates, @JsonKey(name: 'VisibleInActionsList')  bool visibleInActionsList, @JsonKey(name: 'UserTitleEnabled')  bool userTitleEnabled, @JsonKey(name: 'Controllers')  List<ManifestController> controllers, @JsonKey(name: 'Encoder')  ManifestEncoder? encoder)  $default,) {final _that = this;
switch (_that) {
case _ManifestAction():
return $default(_that.uuid,_that.name,_that.icon,_that.states,_that.propertyInspectorPath,_that.supportedInMultiActions,_that.tooltip,_that.disableCaching,_that.disableAutomaticStates,_that.visibleInActionsList,_that.userTitleEnabled,_that.controllers,_that.encoder);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'UUID')  String? uuid, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'States')  List<ManifestActionState> states, @JsonKey(name: 'PropertyInspectorPath')  String? propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions')  bool supportedInMultiActions, @JsonKey(name: 'Tooltip')  String? tooltip, @JsonKey(name: 'DisableCaching')  bool disableCaching, @JsonKey(name: 'DisableAutomaticStates')  bool disableAutomaticStates, @JsonKey(name: 'VisibleInActionsList')  bool visibleInActionsList, @JsonKey(name: 'UserTitleEnabled')  bool userTitleEnabled, @JsonKey(name: 'Controllers')  List<ManifestController> controllers, @JsonKey(name: 'Encoder')  ManifestEncoder? encoder)?  $default,) {final _that = this;
switch (_that) {
case _ManifestAction() when $default != null:
return $default(_that.uuid,_that.name,_that.icon,_that.states,_that.propertyInspectorPath,_that.supportedInMultiActions,_that.tooltip,_that.disableCaching,_that.disableAutomaticStates,_that.visibleInActionsList,_that.userTitleEnabled,_that.controllers,_that.encoder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestAction implements ManifestAction {
  const _ManifestAction({@JsonKey(name: 'UUID') this.uuid, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Icon') this.icon, @JsonKey(name: 'States') final  List<ManifestActionState> states = const [], @JsonKey(name: 'PropertyInspectorPath') this.propertyInspectorPath, @JsonKey(name: 'SupportedInMultiActions') this.supportedInMultiActions = true, @JsonKey(name: 'Tooltip') this.tooltip, @JsonKey(name: 'DisableCaching') this.disableCaching = false, @JsonKey(name: 'DisableAutomaticStates') this.disableAutomaticStates = false, @JsonKey(name: 'VisibleInActionsList') this.visibleInActionsList = true, @JsonKey(name: 'UserTitleEnabled') this.userTitleEnabled = true, @JsonKey(name: 'Controllers') final  List<ManifestController> controllers = const [ManifestController.keypad], @JsonKey(name: 'Encoder') this.encoder}): assert(uuid == null || (uuid != null && uuid != ""), 'uuid must be a non-empty string if provided'),assert(name != null && name != "", 'name must be a non-empty string'),_states = states,_controllers = controllers;
  factory _ManifestAction.fromJson(Map<String, dynamic> json) => _$ManifestActionFromJson(json);

@override@JsonKey(name: 'UUID') final  String? uuid;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Icon') final  String? icon;
 final  List<ManifestActionState> _states;
@override@JsonKey(name: 'States') List<ManifestActionState> get states {
  if (_states is EqualUnmodifiableListView) return _states;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_states);
}

@override@JsonKey(name: 'PropertyInspectorPath') final  String? propertyInspectorPath;
@override@JsonKey(name: 'SupportedInMultiActions') final  bool supportedInMultiActions;
@override@JsonKey(name: 'Tooltip') final  String? tooltip;
@override@JsonKey(name: 'DisableCaching') final  bool disableCaching;
@override@JsonKey(name: 'DisableAutomaticStates') final  bool disableAutomaticStates;
@override@JsonKey(name: 'VisibleInActionsList') final  bool visibleInActionsList;
@override@JsonKey(name: 'UserTitleEnabled') final  bool userTitleEnabled;
 final  List<ManifestController> _controllers;
@override@JsonKey(name: 'Controllers') List<ManifestController> get controllers {
  if (_controllers is EqualUnmodifiableListView) return _controllers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_controllers);
}

@override@JsonKey(name: 'Encoder') final  ManifestEncoder? encoder;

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
String toString() {
  return 'ManifestAction(uuid: $uuid, name: $name, icon: $icon, states: $states, propertyInspectorPath: $propertyInspectorPath, supportedInMultiActions: $supportedInMultiActions, tooltip: $tooltip, disableCaching: $disableCaching, disableAutomaticStates: $disableAutomaticStates, visibleInActionsList: $visibleInActionsList, userTitleEnabled: $userTitleEnabled, controllers: $controllers, encoder: $encoder)';
}


}

/// @nodoc
abstract mixin class _$ManifestActionCopyWith<$Res> implements $ManifestActionCopyWith<$Res> {
  factory _$ManifestActionCopyWith(_ManifestAction value, $Res Function(_ManifestAction) _then) = __$ManifestActionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'UUID') String? uuid,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'States') List<ManifestActionState> states,@JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,@JsonKey(name: 'SupportedInMultiActions') bool supportedInMultiActions,@JsonKey(name: 'Tooltip') String? tooltip,@JsonKey(name: 'DisableCaching') bool disableCaching,@JsonKey(name: 'DisableAutomaticStates') bool disableAutomaticStates,@JsonKey(name: 'VisibleInActionsList') bool visibleInActionsList,@JsonKey(name: 'UserTitleEnabled') bool userTitleEnabled,@JsonKey(name: 'Controllers') List<ManifestController> controllers,@JsonKey(name: 'Encoder') ManifestEncoder? encoder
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
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = freezed,Object? icon = freezed,Object? states = null,Object? propertyInspectorPath = freezed,Object? supportedInMultiActions = null,Object? tooltip = freezed,Object? disableCaching = null,Object? disableAutomaticStates = null,Object? visibleInActionsList = null,Object? userTitleEnabled = null,Object? controllers = null,Object? encoder = freezed,}) {
  return _then(_ManifestAction(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,states: null == states ? _self._states : states // ignore: cast_nullable_to_non_nullable
as List<ManifestActionState>,propertyInspectorPath: freezed == propertyInspectorPath ? _self.propertyInspectorPath : propertyInspectorPath // ignore: cast_nullable_to_non_nullable
as String?,supportedInMultiActions: null == supportedInMultiActions ? _self.supportedInMultiActions : supportedInMultiActions // ignore: cast_nullable_to_non_nullable
as bool,tooltip: freezed == tooltip ? _self.tooltip : tooltip // ignore: cast_nullable_to_non_nullable
as String?,disableCaching: null == disableCaching ? _self.disableCaching : disableCaching // ignore: cast_nullable_to_non_nullable
as bool,disableAutomaticStates: null == disableAutomaticStates ? _self.disableAutomaticStates : disableAutomaticStates // ignore: cast_nullable_to_non_nullable
as bool,visibleInActionsList: null == visibleInActionsList ? _self.visibleInActionsList : visibleInActionsList // ignore: cast_nullable_to_non_nullable
as bool,userTitleEnabled: null == userTitleEnabled ? _self.userTitleEnabled : userTitleEnabled // ignore: cast_nullable_to_non_nullable
as bool,controllers: null == controllers ? _self._controllers : controllers // ignore: cast_nullable_to_non_nullable
as List<ManifestController>,encoder: freezed == encoder ? _self.encoder : encoder // ignore: cast_nullable_to_non_nullable
as ManifestEncoder?,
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
mixin _$ManifestActionState {

@JsonKey(name: 'Image') String? get image;@JsonKey(name: 'MultiActionImage') String? get multiActionImage;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Title') String? get title;@JsonKey(name: 'ShowTitle') String? get showTitle;@JsonKey(name: 'TitleColor') String? get titleColor;@JsonKey(name: 'TitleAlignment') ManifestTitleAlignment? get titleAlignment;@JsonKey(name: 'FontFamily') String? get fontFamily;@JsonKey(name: 'FontStyle') ManifestFontStyle? get fontStyle;@JsonKey(name: 'FontSize') String? get fontSize;@JsonKey(name: 'FontUnderline') bool get fontUnderline;
/// Create a copy of ManifestActionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestActionStateCopyWith<ManifestActionState> get copyWith => _$ManifestActionStateCopyWithImpl<ManifestActionState>(this as ManifestActionState, _$identity);

  /// Serializes this ManifestActionState to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ManifestActionState(image: $image, multiActionImage: $multiActionImage, name: $name, title: $title, showTitle: $showTitle, titleColor: $titleColor, titleAlignment: $titleAlignment, fontFamily: $fontFamily, fontStyle: $fontStyle, fontSize: $fontSize, fontUnderline: $fontUnderline)';
}


}

/// @nodoc
abstract mixin class $ManifestActionStateCopyWith<$Res>  {
  factory $ManifestActionStateCopyWith(ManifestActionState value, $Res Function(ManifestActionState) _then) = _$ManifestActionStateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Image') String? image,@JsonKey(name: 'MultiActionImage') String? multiActionImage,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Title') String? title,@JsonKey(name: 'ShowTitle') String? showTitle,@JsonKey(name: 'TitleColor') String? titleColor,@JsonKey(name: 'TitleAlignment') ManifestTitleAlignment? titleAlignment,@JsonKey(name: 'FontFamily') String? fontFamily,@JsonKey(name: 'FontStyle') ManifestFontStyle? fontStyle,@JsonKey(name: 'FontSize') String? fontSize,@JsonKey(name: 'FontUnderline') bool fontUnderline
});




}
/// @nodoc
class _$ManifestActionStateCopyWithImpl<$Res>
    implements $ManifestActionStateCopyWith<$Res> {
  _$ManifestActionStateCopyWithImpl(this._self, this._then);

  final ManifestActionState _self;
  final $Res Function(ManifestActionState) _then;

/// Create a copy of ManifestActionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image = freezed,Object? multiActionImage = freezed,Object? name = freezed,Object? title = freezed,Object? showTitle = freezed,Object? titleColor = freezed,Object? titleAlignment = freezed,Object? fontFamily = freezed,Object? fontStyle = freezed,Object? fontSize = freezed,Object? fontUnderline = null,}) {
  return _then(_self.copyWith(
image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,multiActionImage: freezed == multiActionImage ? _self.multiActionImage : multiActionImage // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,showTitle: freezed == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
as String?,titleColor: freezed == titleColor ? _self.titleColor : titleColor // ignore: cast_nullable_to_non_nullable
as String?,titleAlignment: freezed == titleAlignment ? _self.titleAlignment : titleAlignment // ignore: cast_nullable_to_non_nullable
as ManifestTitleAlignment?,fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fontStyle: freezed == fontStyle ? _self.fontStyle : fontStyle // ignore: cast_nullable_to_non_nullable
as ManifestFontStyle?,fontSize: freezed == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as String?,fontUnderline: null == fontUnderline ? _self.fontUnderline : fontUnderline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ManifestActionState].
extension ManifestActionStatePatterns on ManifestActionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManifestActionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManifestActionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManifestActionState value)  $default,){
final _that = this;
switch (_that) {
case _ManifestActionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManifestActionState value)?  $default,){
final _that = this;
switch (_that) {
case _ManifestActionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Image')  String? image, @JsonKey(name: 'MultiActionImage')  String? multiActionImage, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Title')  String? title, @JsonKey(name: 'ShowTitle')  String? showTitle, @JsonKey(name: 'TitleColor')  String? titleColor, @JsonKey(name: 'TitleAlignment')  ManifestTitleAlignment? titleAlignment, @JsonKey(name: 'FontFamily')  String? fontFamily, @JsonKey(name: 'FontStyle')  ManifestFontStyle? fontStyle, @JsonKey(name: 'FontSize')  String? fontSize, @JsonKey(name: 'FontUnderline')  bool fontUnderline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestActionState() when $default != null:
return $default(_that.image,_that.multiActionImage,_that.name,_that.title,_that.showTitle,_that.titleColor,_that.titleAlignment,_that.fontFamily,_that.fontStyle,_that.fontSize,_that.fontUnderline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Image')  String? image, @JsonKey(name: 'MultiActionImage')  String? multiActionImage, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Title')  String? title, @JsonKey(name: 'ShowTitle')  String? showTitle, @JsonKey(name: 'TitleColor')  String? titleColor, @JsonKey(name: 'TitleAlignment')  ManifestTitleAlignment? titleAlignment, @JsonKey(name: 'FontFamily')  String? fontFamily, @JsonKey(name: 'FontStyle')  ManifestFontStyle? fontStyle, @JsonKey(name: 'FontSize')  String? fontSize, @JsonKey(name: 'FontUnderline')  bool fontUnderline)  $default,) {final _that = this;
switch (_that) {
case _ManifestActionState():
return $default(_that.image,_that.multiActionImage,_that.name,_that.title,_that.showTitle,_that.titleColor,_that.titleAlignment,_that.fontFamily,_that.fontStyle,_that.fontSize,_that.fontUnderline);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Image')  String? image, @JsonKey(name: 'MultiActionImage')  String? multiActionImage, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Title')  String? title, @JsonKey(name: 'ShowTitle')  String? showTitle, @JsonKey(name: 'TitleColor')  String? titleColor, @JsonKey(name: 'TitleAlignment')  ManifestTitleAlignment? titleAlignment, @JsonKey(name: 'FontFamily')  String? fontFamily, @JsonKey(name: 'FontStyle')  ManifestFontStyle? fontStyle, @JsonKey(name: 'FontSize')  String? fontSize, @JsonKey(name: 'FontUnderline')  bool fontUnderline)?  $default,) {final _that = this;
switch (_that) {
case _ManifestActionState() when $default != null:
return $default(_that.image,_that.multiActionImage,_that.name,_that.title,_that.showTitle,_that.titleColor,_that.titleAlignment,_that.fontFamily,_that.fontStyle,_that.fontSize,_that.fontUnderline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestActionState implements ManifestActionState {
  const _ManifestActionState({@JsonKey(name: 'Image') this.image, @JsonKey(name: 'MultiActionImage') this.multiActionImage, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Title') this.title, @JsonKey(name: 'ShowTitle') this.showTitle, @JsonKey(name: 'TitleColor') this.titleColor, @JsonKey(name: 'TitleAlignment') this.titleAlignment, @JsonKey(name: 'FontFamily') this.fontFamily, @JsonKey(name: 'FontStyle') this.fontStyle, @JsonKey(name: 'FontSize') this.fontSize, @JsonKey(name: 'FontUnderline') this.fontUnderline = false}): assert(image != null && image != "", 'Image must be a non-empty string');
  factory _ManifestActionState.fromJson(Map<String, dynamic> json) => _$ManifestActionStateFromJson(json);

@override@JsonKey(name: 'Image') final  String? image;
@override@JsonKey(name: 'MultiActionImage') final  String? multiActionImage;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Title') final  String? title;
@override@JsonKey(name: 'ShowTitle') final  String? showTitle;
@override@JsonKey(name: 'TitleColor') final  String? titleColor;
@override@JsonKey(name: 'TitleAlignment') final  ManifestTitleAlignment? titleAlignment;
@override@JsonKey(name: 'FontFamily') final  String? fontFamily;
@override@JsonKey(name: 'FontStyle') final  ManifestFontStyle? fontStyle;
@override@JsonKey(name: 'FontSize') final  String? fontSize;
@override@JsonKey(name: 'FontUnderline') final  bool fontUnderline;

/// Create a copy of ManifestActionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManifestActionStateCopyWith<_ManifestActionState> get copyWith => __$ManifestActionStateCopyWithImpl<_ManifestActionState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManifestActionStateToJson(this, );
}



@override
String toString() {
  return 'ManifestActionState(image: $image, multiActionImage: $multiActionImage, name: $name, title: $title, showTitle: $showTitle, titleColor: $titleColor, titleAlignment: $titleAlignment, fontFamily: $fontFamily, fontStyle: $fontStyle, fontSize: $fontSize, fontUnderline: $fontUnderline)';
}


}

/// @nodoc
abstract mixin class _$ManifestActionStateCopyWith<$Res> implements $ManifestActionStateCopyWith<$Res> {
  factory _$ManifestActionStateCopyWith(_ManifestActionState value, $Res Function(_ManifestActionState) _then) = __$ManifestActionStateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Image') String? image,@JsonKey(name: 'MultiActionImage') String? multiActionImage,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Title') String? title,@JsonKey(name: 'ShowTitle') String? showTitle,@JsonKey(name: 'TitleColor') String? titleColor,@JsonKey(name: 'TitleAlignment') ManifestTitleAlignment? titleAlignment,@JsonKey(name: 'FontFamily') String? fontFamily,@JsonKey(name: 'FontStyle') ManifestFontStyle? fontStyle,@JsonKey(name: 'FontSize') String? fontSize,@JsonKey(name: 'FontUnderline') bool fontUnderline
});




}
/// @nodoc
class __$ManifestActionStateCopyWithImpl<$Res>
    implements _$ManifestActionStateCopyWith<$Res> {
  __$ManifestActionStateCopyWithImpl(this._self, this._then);

  final _ManifestActionState _self;
  final $Res Function(_ManifestActionState) _then;

/// Create a copy of ManifestActionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image = freezed,Object? multiActionImage = freezed,Object? name = freezed,Object? title = freezed,Object? showTitle = freezed,Object? titleColor = freezed,Object? titleAlignment = freezed,Object? fontFamily = freezed,Object? fontStyle = freezed,Object? fontSize = freezed,Object? fontUnderline = null,}) {
  return _then(_ManifestActionState(
image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,multiActionImage: freezed == multiActionImage ? _self.multiActionImage : multiActionImage // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,showTitle: freezed == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
as String?,titleColor: freezed == titleColor ? _self.titleColor : titleColor // ignore: cast_nullable_to_non_nullable
as String?,titleAlignment: freezed == titleAlignment ? _self.titleAlignment : titleAlignment // ignore: cast_nullable_to_non_nullable
as ManifestTitleAlignment?,fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fontStyle: freezed == fontStyle ? _self.fontStyle : fontStyle // ignore: cast_nullable_to_non_nullable
as ManifestFontStyle?,fontSize: freezed == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as String?,fontUnderline: null == fontUnderline ? _self.fontUnderline : fontUnderline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ManifestEncoder {

@JsonKey(name: 'background') String? get background;@JsonKey(name: 'Icon') String? get icon;@JsonKey(name: 'layout') String? get layout;@JsonKey(name: 'StackColor') String? get stackColor;@JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? get triggerDescription;
/// Create a copy of ManifestEncoder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestEncoderCopyWith<ManifestEncoder> get copyWith => _$ManifestEncoderCopyWithImpl<ManifestEncoder>(this as ManifestEncoder, _$identity);

  /// Serializes this ManifestEncoder to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ManifestEncoder(background: $background, icon: $icon, layout: $layout, stackColor: $stackColor, triggerDescription: $triggerDescription)';
}


}

/// @nodoc
abstract mixin class $ManifestEncoderCopyWith<$Res>  {
  factory $ManifestEncoderCopyWith(ManifestEncoder value, $Res Function(ManifestEncoder) _then) = _$ManifestEncoderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'background') String? background,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'layout') String? layout,@JsonKey(name: 'StackColor') String? stackColor,@JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? triggerDescription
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
@pragma('vm:prefer-inline') @override $Res call({Object? background = freezed,Object? icon = freezed,Object? layout = freezed,Object? stackColor = freezed,Object? triggerDescription = freezed,}) {
  return _then(_self.copyWith(
background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'background')  String? background, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'layout')  String? layout, @JsonKey(name: 'StackColor')  String? stackColor, @JsonKey(name: 'TriggerDescription')  ManifestTriggerDescription? triggerDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManifestEncoder() when $default != null:
return $default(_that.background,_that.icon,_that.layout,_that.stackColor,_that.triggerDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'background')  String? background, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'layout')  String? layout, @JsonKey(name: 'StackColor')  String? stackColor, @JsonKey(name: 'TriggerDescription')  ManifestTriggerDescription? triggerDescription)  $default,) {final _that = this;
switch (_that) {
case _ManifestEncoder():
return $default(_that.background,_that.icon,_that.layout,_that.stackColor,_that.triggerDescription);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'background')  String? background, @JsonKey(name: 'Icon')  String? icon, @JsonKey(name: 'layout')  String? layout, @JsonKey(name: 'StackColor')  String? stackColor, @JsonKey(name: 'TriggerDescription')  ManifestTriggerDescription? triggerDescription)?  $default,) {final _that = this;
switch (_that) {
case _ManifestEncoder() when $default != null:
return $default(_that.background,_that.icon,_that.layout,_that.stackColor,_that.triggerDescription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestEncoder implements ManifestEncoder {
  const _ManifestEncoder({@JsonKey(name: 'background') this.background, @JsonKey(name: 'Icon') this.icon, @JsonKey(name: 'layout') this.layout, @JsonKey(name: 'StackColor') this.stackColor, @JsonKey(name: 'TriggerDescription') this.triggerDescription});
  factory _ManifestEncoder.fromJson(Map<String, dynamic> json) => _$ManifestEncoderFromJson(json);

@override@JsonKey(name: 'background') final  String? background;
@override@JsonKey(name: 'Icon') final  String? icon;
@override@JsonKey(name: 'layout') final  String? layout;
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
String toString() {
  return 'ManifestEncoder(background: $background, icon: $icon, layout: $layout, stackColor: $stackColor, triggerDescription: $triggerDescription)';
}


}

/// @nodoc
abstract mixin class _$ManifestEncoderCopyWith<$Res> implements $ManifestEncoderCopyWith<$Res> {
  factory _$ManifestEncoderCopyWith(_ManifestEncoder value, $Res Function(_ManifestEncoder) _then) = __$ManifestEncoderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'background') String? background,@JsonKey(name: 'Icon') String? icon,@JsonKey(name: 'layout') String? layout,@JsonKey(name: 'StackColor') String? stackColor,@JsonKey(name: 'TriggerDescription') ManifestTriggerDescription? triggerDescription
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
@override @pragma('vm:prefer-inline') $Res call({Object? background = freezed,Object? icon = freezed,Object? layout = freezed,Object? stackColor = freezed,Object? triggerDescription = freezed,}) {
  return _then(_ManifestEncoder(
background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,layout: freezed == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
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
mixin _$ManifestTriggerDescription {

@JsonKey(name: 'Rotate') String? get rotate;@JsonKey(name: 'Push') String? get push;@JsonKey(name: 'Touch') String? get touch;@JsonKey(name: 'LongTouch') String? get longTouch;
/// Create a copy of ManifestTriggerDescription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestTriggerDescriptionCopyWith<ManifestTriggerDescription> get copyWith => _$ManifestTriggerDescriptionCopyWithImpl<ManifestTriggerDescription>(this as ManifestTriggerDescription, _$identity);

  /// Serializes this ManifestTriggerDescription to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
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

class _ManifestTriggerDescription implements ManifestTriggerDescription {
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
String toString() {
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
mixin _$ManifestProfile {

@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'DeviceType') int? get deviceType;@JsonKey(name: 'Readonly') bool get readonly;@JsonKey(name: 'DontAutoSwitchWhenInstalled') bool get dontAutoSwitchWhenInstalled;
/// Create a copy of ManifestProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestProfileCopyWith<ManifestProfile> get copyWith => _$ManifestProfileCopyWithImpl<ManifestProfile>(this as ManifestProfile, _$identity);

  /// Serializes this ManifestProfile to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ManifestProfile(name: $name, deviceType: $deviceType, readonly: $readonly, dontAutoSwitchWhenInstalled: $dontAutoSwitchWhenInstalled)';
}


}

/// @nodoc
abstract mixin class $ManifestProfileCopyWith<$Res>  {
  factory $ManifestProfileCopyWith(ManifestProfile value, $Res Function(ManifestProfile) _then) = _$ManifestProfileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Name') String? name,@JsonKey(name: 'DeviceType') int? deviceType,@JsonKey(name: 'Readonly') bool readonly,@JsonKey(name: 'DontAutoSwitchWhenInstalled') bool dontAutoSwitchWhenInstalled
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
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? deviceType = freezed,Object? readonly = null,Object? dontAutoSwitchWhenInstalled = null,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,deviceType: freezed == deviceType ? _self.deviceType : deviceType // ignore: cast_nullable_to_non_nullable
as int?,readonly: null == readonly ? _self.readonly : readonly // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Name')  String? name, @JsonKey(name: 'DeviceType')  int? deviceType, @JsonKey(name: 'Readonly')  bool readonly, @JsonKey(name: 'DontAutoSwitchWhenInstalled')  bool dontAutoSwitchWhenInstalled)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Name')  String? name, @JsonKey(name: 'DeviceType')  int? deviceType, @JsonKey(name: 'Readonly')  bool readonly, @JsonKey(name: 'DontAutoSwitchWhenInstalled')  bool dontAutoSwitchWhenInstalled)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Name')  String? name, @JsonKey(name: 'DeviceType')  int? deviceType, @JsonKey(name: 'Readonly')  bool readonly, @JsonKey(name: 'DontAutoSwitchWhenInstalled')  bool dontAutoSwitchWhenInstalled)?  $default,) {final _that = this;
switch (_that) {
case _ManifestProfile() when $default != null:
return $default(_that.name,_that.deviceType,_that.readonly,_that.dontAutoSwitchWhenInstalled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestProfile implements ManifestProfile {
  const _ManifestProfile({@JsonKey(name: 'Name') this.name, @JsonKey(name: 'DeviceType') this.deviceType, @JsonKey(name: 'Readonly') this.readonly = false, @JsonKey(name: 'DontAutoSwitchWhenInstalled') this.dontAutoSwitchWhenInstalled = false}): assert(name != null && name != "", 'Name must be a non-empty string if provided'),assert(deviceType == null || (deviceType != null && deviceType > 0), 'Device type must be a positive integer if provided');
  factory _ManifestProfile.fromJson(Map<String, dynamic> json) => _$ManifestProfileFromJson(json);

@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'DeviceType') final  int? deviceType;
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
String toString() {
  return 'ManifestProfile(name: $name, deviceType: $deviceType, readonly: $readonly, dontAutoSwitchWhenInstalled: $dontAutoSwitchWhenInstalled)';
}


}

/// @nodoc
abstract mixin class _$ManifestProfileCopyWith<$Res> implements $ManifestProfileCopyWith<$Res> {
  factory _$ManifestProfileCopyWith(_ManifestProfile value, $Res Function(_ManifestProfile) _then) = __$ManifestProfileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Name') String? name,@JsonKey(name: 'DeviceType') int? deviceType,@JsonKey(name: 'Readonly') bool readonly,@JsonKey(name: 'DontAutoSwitchWhenInstalled') bool dontAutoSwitchWhenInstalled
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
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? deviceType = freezed,Object? readonly = null,Object? dontAutoSwitchWhenInstalled = null,}) {
  return _then(_ManifestProfile(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,deviceType: freezed == deviceType ? _self.deviceType : deviceType // ignore: cast_nullable_to_non_nullable
as int?,readonly: null == readonly ? _self.readonly : readonly // ignore: cast_nullable_to_non_nullable
as bool,dontAutoSwitchWhenInstalled: null == dontAutoSwitchWhenInstalled ? _self.dontAutoSwitchWhenInstalled : dontAutoSwitchWhenInstalled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ManifestApplicationsToMonitor {

@JsonKey(name: 'mac') List<String> get mac;@JsonKey(name: 'windows') List<String> get windows;
/// Create a copy of ManifestApplicationsToMonitor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManifestApplicationsToMonitorCopyWith<ManifestApplicationsToMonitor> get copyWith => _$ManifestApplicationsToMonitorCopyWithImpl<ManifestApplicationsToMonitor>(this as ManifestApplicationsToMonitor, _$identity);

  /// Serializes this ManifestApplicationsToMonitor to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ManifestApplicationsToMonitor(mac: $mac, windows: $windows)';
}


}

/// @nodoc
abstract mixin class $ManifestApplicationsToMonitorCopyWith<$Res>  {
  factory $ManifestApplicationsToMonitorCopyWith(ManifestApplicationsToMonitor value, $Res Function(ManifestApplicationsToMonitor) _then) = _$ManifestApplicationsToMonitorCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'mac') List<String> mac,@JsonKey(name: 'windows') List<String> windows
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
@pragma('vm:prefer-inline') @override $Res call({Object? mac = null,Object? windows = null,}) {
  return _then(_self.copyWith(
mac: null == mac ? _self.mac : mac // ignore: cast_nullable_to_non_nullable
as List<String>,windows: null == windows ? _self.windows : windows // ignore: cast_nullable_to_non_nullable
as List<String>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'mac')  List<String> mac, @JsonKey(name: 'windows')  List<String> windows)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'mac')  List<String> mac, @JsonKey(name: 'windows')  List<String> windows)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'mac')  List<String> mac, @JsonKey(name: 'windows')  List<String> windows)?  $default,) {final _that = this;
switch (_that) {
case _ManifestApplicationsToMonitor() when $default != null:
return $default(_that.mac,_that.windows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManifestApplicationsToMonitor implements ManifestApplicationsToMonitor {
  const _ManifestApplicationsToMonitor({@JsonKey(name: 'mac') final  List<String> mac = const [], @JsonKey(name: 'windows') final  List<String> windows = const []}): _mac = mac,_windows = windows;
  factory _ManifestApplicationsToMonitor.fromJson(Map<String, dynamic> json) => _$ManifestApplicationsToMonitorFromJson(json);

 final  List<String> _mac;
@override@JsonKey(name: 'mac') List<String> get mac {
  if (_mac is EqualUnmodifiableListView) return _mac;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mac);
}

 final  List<String> _windows;
@override@JsonKey(name: 'windows') List<String> get windows {
  if (_windows is EqualUnmodifiableListView) return _windows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windows);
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
String toString() {
  return 'ManifestApplicationsToMonitor(mac: $mac, windows: $windows)';
}


}

/// @nodoc
abstract mixin class _$ManifestApplicationsToMonitorCopyWith<$Res> implements $ManifestApplicationsToMonitorCopyWith<$Res> {
  factory _$ManifestApplicationsToMonitorCopyWith(_ManifestApplicationsToMonitor value, $Res Function(_ManifestApplicationsToMonitor) _then) = __$ManifestApplicationsToMonitorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'mac') List<String> mac,@JsonKey(name: 'windows') List<String> windows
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
@override @pragma('vm:prefer-inline') $Res call({Object? mac = null,Object? windows = null,}) {
  return _then(_ManifestApplicationsToMonitor(
mac: null == mac ? _self._mac : mac // ignore: cast_nullable_to_non_nullable
as List<String>,windows: null == windows ? _self._windows : windows // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on

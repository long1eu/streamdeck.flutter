// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tapper_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TapperSettings {

  int get remaining;

  int get usedToday;

  int get lastDose;

  DisplayMode get display;

  String get statusUrl;

  String get logUrl;

  int get maxBackoffSeconds;

  int get maxDose;

  int get defaultDose;

  int get confirmThreshold;

  String get units;

  String get bgColor;

  String get barStartColorRemaining;

  String get barEndColorRemaining;

  String get barStartColorUsed;

  String get barEndColorUsed;

  String get doseStartColor;

  String get doseEndColor;

  /// Create a copy of TapperSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TapperSettingsCopyWith<TapperSettings> get copyWith =>
      _$TapperSettingsCopyWithImpl<TapperSettings>(this as TapperSettings, _$identity);

  /// Serializes this TapperSettings to a JSON map.
  Map<String, dynamic> toJson();


  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is TapperSettings &&
        (identical(other.remaining, remaining) || other.remaining == remaining) &&
        (identical(other.usedToday, usedToday) || other.usedToday == usedToday) &&
        (identical(other.lastDose, lastDose) || other.lastDose == lastDose) &&
        (identical(other.display, display) || other.display == display) &&
        (identical(other.statusUrl, statusUrl) || other.statusUrl == statusUrl) &&
        (identical(other.logUrl, logUrl) || other.logUrl == logUrl) &&
        (identical(other.maxBackoffSeconds, maxBackoffSeconds) || other.maxBackoffSeconds == maxBackoffSeconds) &&
        (identical(other.maxDose, maxDose) || other.maxDose == maxDose) &&
        (identical(other.defaultDose, defaultDose) || other.defaultDose == defaultDose) &&
        (identical(other.confirmThreshold, confirmThreshold) || other.confirmThreshold == confirmThreshold) &&
        (identical(other.units, units) || other.units == units) &&
        (identical(other.bgColor, bgColor) || other.bgColor == bgColor) &&
        (identical(other.barStartColorRemaining, barStartColorRemaining) ||
            other.barStartColorRemaining == barStartColorRemaining) &&
        (identical(other.barEndColorRemaining, barEndColorRemaining) ||
            other.barEndColorRemaining == barEndColorRemaining) &&
        (identical(other.barStartColorUsed, barStartColorUsed) || other.barStartColorUsed == barStartColorUsed) &&
        (identical(other.barEndColorUsed, barEndColorUsed) || other.barEndColorUsed == barEndColorUsed) &&
        (identical(other.doseStartColor, doseStartColor) || other.doseStartColor == doseStartColor) &&
        (identical(other.doseEndColor, doseEndColor) || other.doseEndColor == doseEndColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          remaining,
          usedToday,
          lastDose,
          display,
          statusUrl,
          logUrl,
          maxBackoffSeconds,
          maxDose,
          defaultDose,
          confirmThreshold,
          units,
          bgColor,
          barStartColorRemaining,
          barEndColorRemaining,
          barStartColorUsed,
          barEndColorUsed,
          doseStartColor,
          doseEndColor);

  @override
  String toString() {
    return 'TapperSettings(remaining: $remaining, usedToday: $usedToday, lastDose: $lastDose, display: $display, statusUrl: $statusUrl, logUrl: $logUrl, maxBackoffSeconds: $maxBackoffSeconds, maxDose: $maxDose, defaultDose: $defaultDose, confirmThreshold: $confirmThreshold, units: $units, bgColor: $bgColor, barStartColorRemaining: $barStartColorRemaining, barEndColorRemaining: $barEndColorRemaining, barStartColorUsed: $barStartColorUsed, barEndColorUsed: $barEndColorUsed, doseStartColor: $doseStartColor, doseEndColor: $doseEndColor)';
  }


}

/// @nodoc
abstract mixin class $TapperSettingsCopyWith<$Res> {
  factory $TapperSettingsCopyWith(TapperSettings value,
      $Res Function(TapperSettings) _then) = _$TapperSettingsCopyWithImpl;

  @useResult
  $Res call({
    int remaining, int usedToday, int lastDose, DisplayMode display, String statusUrl, String logUrl, int maxBackoffSeconds, int maxDose, int defaultDose, int confirmThreshold, String units, String bgColor, String barStartColorRemaining, String barEndColorRemaining, String barStartColorUsed, String barEndColorUsed, String doseStartColor, String doseEndColor
  });


}

/// @nodoc
class _$TapperSettingsCopyWithImpl<$Res>
    implements $TapperSettingsCopyWith<$Res> {
  _$TapperSettingsCopyWithImpl(this._self, this._then);

  final TapperSettings _self;
  final $Res Function(TapperSettings) _then;

  /// Create a copy of TapperSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call(
      {Object? remaining = null, Object? usedToday = null, Object? lastDose = null, Object? display = null, Object? statusUrl = null, Object? logUrl = null, Object? maxBackoffSeconds = null, Object? maxDose = null, Object? defaultDose = null, Object? confirmThreshold = null, Object? units = null, Object? bgColor = null, Object? barStartColorRemaining = null, Object? barEndColorRemaining = null, Object? barStartColorUsed = null, Object? barEndColorUsed = null, Object? doseStartColor = null, Object? doseEndColor = null,}) {
    return _then(_self.copyWith(
      remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
      as int,
      usedToday: null == usedToday ? _self.usedToday : usedToday // ignore: cast_nullable_to_non_nullable
      as int,
      lastDose: null == lastDose ? _self.lastDose : lastDose // ignore: cast_nullable_to_non_nullable
      as int,
      display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
      as DisplayMode,
      statusUrl: null == statusUrl ? _self.statusUrl : statusUrl // ignore: cast_nullable_to_non_nullable
      as String,
      logUrl: null == logUrl ? _self.logUrl : logUrl // ignore: cast_nullable_to_non_nullable
      as String,
      maxBackoffSeconds: null == maxBackoffSeconds
          ? _self.maxBackoffSeconds
          : maxBackoffSeconds // ignore: cast_nullable_to_non_nullable
      as int,
      maxDose: null == maxDose ? _self.maxDose : maxDose // ignore: cast_nullable_to_non_nullable
      as int,
      defaultDose: null == defaultDose ? _self.defaultDose : defaultDose // ignore: cast_nullable_to_non_nullable
      as int,
      confirmThreshold: null == confirmThreshold
          ? _self.confirmThreshold
          : confirmThreshold // ignore: cast_nullable_to_non_nullable
      as int,
      units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
      as String,
      bgColor: null == bgColor ? _self.bgColor : bgColor // ignore: cast_nullable_to_non_nullable
      as String,
      barStartColorRemaining: null == barStartColorRemaining
          ? _self.barStartColorRemaining
          : barStartColorRemaining // ignore: cast_nullable_to_non_nullable
      as String,
      barEndColorRemaining: null == barEndColorRemaining
          ? _self.barEndColorRemaining
          : barEndColorRemaining // ignore: cast_nullable_to_non_nullable
      as String,
      barStartColorUsed: null == barStartColorUsed
          ? _self.barStartColorUsed
          : barStartColorUsed // ignore: cast_nullable_to_non_nullable
      as String,
      barEndColorUsed: null == barEndColorUsed
          ? _self.barEndColorUsed
          : barEndColorUsed // ignore: cast_nullable_to_non_nullable
      as String,
      doseStartColor: null == doseStartColor
          ? _self.doseStartColor
          : doseStartColor // ignore: cast_nullable_to_non_nullable
      as String,
      doseEndColor: null == doseEndColor ? _self.doseEndColor : doseEndColor // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }

}


/// Adds pattern-matching-related methods to [TapperSettings].
extension TapperSettingsPatterns on TapperSettings {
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

  TResult Function( _TapperSettings value)? $default,{required TResult orElse(),}){
  final _that = this;
  switch (_that) {
  case _TapperSettings() when $default != null:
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

  @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TapperSettings value) $default,){
  final _that = this;
  switch (_that) {
  case _TapperSettings():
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

  @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TapperSettings value)? $default,){
  final _that = this;
  switch (_that) {
  case _TapperSettings() when $default != null:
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

  @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int remaining, int usedToday, int lastDose, DisplayMode display, String statusUrl, String logUrl, int maxBackoffSeconds, int maxDose, int defaultDose, int confirmThreshold, String units, String bgColor, String barStartColorRemaining, String barEndColorRemaining, String barStartColorUsed, String barEndColorUsed, String doseStartColor, String doseEndColor)? $default,{required TResult orElse(),}) {final _that = this;
  switch (_that) {
  case _TapperSettings() when $default != null:
  return $default(_that.remaining,_that.usedToday,_that.lastDose,_that.display,_that.statusUrl,_that.logUrl,_that.maxBackoffSeconds,_that.maxDose,_that.defaultDose,_that.confirmThreshold,_that.units,_that.bgColor,_that.barStartColorRemaining,_that.barEndColorRemaining,_that.barStartColorUsed,_that.barEndColorUsed,_that.doseStartColor,_that.doseEndColor);case _:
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

  @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int remaining, int usedToday, int lastDose, DisplayMode display, String statusUrl, String logUrl, int maxBackoffSeconds, int maxDose, int defaultDose, int confirmThreshold, String units, String bgColor, String barStartColorRemaining, String barEndColorRemaining, String barStartColorUsed, String barEndColorUsed, String doseStartColor, String doseEndColor) $default,) {final _that = this;
  switch (_that) {
  case _TapperSettings():
  return $default(_that.remaining,_that.usedToday,_that.lastDose,_that.display,_that.statusUrl,_that.logUrl,_that.maxBackoffSeconds,_that.maxDose,_that.defaultDose,_that.confirmThreshold,_that.units,_that.bgColor,_that.barStartColorRemaining,_that.barEndColorRemaining,_that.barStartColorUsed,_that.barEndColorUsed,_that.doseStartColor,_that.doseEndColor);}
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

  @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int remaining, int usedToday, int lastDose, DisplayMode display, String statusUrl, String logUrl, int maxBackoffSeconds, int maxDose, int defaultDose, int confirmThreshold, String units, String bgColor, String barStartColorRemaining, String barEndColorRemaining, String barStartColorUsed, String barEndColorUsed, String doseStartColor, String doseEndColor)? $default,) {final _that = this;
  switch (_that) {
  case _TapperSettings() when $default != null:
  return $default(_that.remaining,_that.usedToday,_that.lastDose,_that.display,_that.statusUrl,_that.logUrl,_that.maxBackoffSeconds,_that.maxDose,_that.defaultDose,_that.confirmThreshold,_that.units,_that.bgColor,_that.barStartColorRemaining,_that.barEndColorRemaining,_that.barStartColorUsed,_that.barEndColorUsed,_that.doseStartColor,_that.doseEndColor);case _:
  return null;

  }
  }

}

/// @nodoc
@JsonSerializable()
class _TapperSettings extends TapperSettings {
  const _TapperSettings({this.remaining = 0, this.usedToday = 0, this.lastDose = 25, this.display = DisplayMode
      .remaining, this.statusUrl = 'https://taper.long1.eu/status', this.logUrl = 'https://taper.long1.eu/log', this.maxBackoffSeconds = 60, this.maxDose = 100, this.defaultDose = 25, this.confirmThreshold = 80, this.units = 'mg', this.bgColor = '#263238', this.barStartColorRemaining = '#FF00BF', this.barEndColorRemaining = '#FF5722', this.barStartColorUsed = '#FFCC00', this.barEndColorUsed = '#00CCFF', this.doseStartColor = '#42A5F5', this.doseEndColor = '#1565C0'})
      : super._();

  factory _TapperSettings.fromJson(Map<String, dynamic> json) => _$TapperSettingsFromJson(json);

  @override
  @JsonKey()
  final int remaining;
  @override
  @JsonKey()
  final int usedToday;
  @override
  @JsonKey()
  final int lastDose;
  @override
  @JsonKey()
  final DisplayMode display;
  @override
  @JsonKey()
  final String statusUrl;
  @override
  @JsonKey()
  final String logUrl;
  @override
  @JsonKey()
  final int maxBackoffSeconds;
  @override
  @JsonKey()
  final int maxDose;
  @override
  @JsonKey()
  final int defaultDose;
  @override
  @JsonKey()
  final int confirmThreshold;
  @override
  @JsonKey()
  final String units;
  @override
  @JsonKey()
  final String bgColor;
  @override
  @JsonKey()
  final String barStartColorRemaining;
  @override
  @JsonKey()
  final String barEndColorRemaining;
  @override
  @JsonKey()
  final String barStartColorUsed;
  @override
  @JsonKey()
  final String barEndColorUsed;
  @override
  @JsonKey()
  final String doseStartColor;
  @override
  @JsonKey()
  final String doseEndColor;

  /// Create a copy of TapperSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TapperSettingsCopyWith<_TapperSettings> get copyWith =>
      __$TapperSettingsCopyWithImpl<_TapperSettings>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TapperSettingsToJson(this,);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _TapperSettings &&
        (identical(other.remaining, remaining) || other.remaining == remaining) &&
        (identical(other.usedToday, usedToday) || other.usedToday == usedToday) &&
        (identical(other.lastDose, lastDose) || other.lastDose == lastDose) &&
        (identical(other.display, display) || other.display == display) &&
        (identical(other.statusUrl, statusUrl) || other.statusUrl == statusUrl) &&
        (identical(other.logUrl, logUrl) || other.logUrl == logUrl) &&
        (identical(other.maxBackoffSeconds, maxBackoffSeconds) || other.maxBackoffSeconds == maxBackoffSeconds) &&
        (identical(other.maxDose, maxDose) || other.maxDose == maxDose) &&
        (identical(other.defaultDose, defaultDose) || other.defaultDose == defaultDose) &&
        (identical(other.confirmThreshold, confirmThreshold) || other.confirmThreshold == confirmThreshold) &&
        (identical(other.units, units) || other.units == units) &&
        (identical(other.bgColor, bgColor) || other.bgColor == bgColor) &&
        (identical(other.barStartColorRemaining, barStartColorRemaining) ||
            other.barStartColorRemaining == barStartColorRemaining) &&
        (identical(other.barEndColorRemaining, barEndColorRemaining) ||
            other.barEndColorRemaining == barEndColorRemaining) &&
        (identical(other.barStartColorUsed, barStartColorUsed) || other.barStartColorUsed == barStartColorUsed) &&
        (identical(other.barEndColorUsed, barEndColorUsed) || other.barEndColorUsed == barEndColorUsed) &&
        (identical(other.doseStartColor, doseStartColor) || other.doseStartColor == doseStartColor) &&
        (identical(other.doseEndColor, doseEndColor) || other.doseEndColor == doseEndColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(
          runtimeType,
          remaining,
          usedToday,
          lastDose,
          display,
          statusUrl,
          logUrl,
          maxBackoffSeconds,
          maxDose,
          defaultDose,
          confirmThreshold,
          units,
          bgColor,
          barStartColorRemaining,
          barEndColorRemaining,
          barStartColorUsed,
          barEndColorUsed,
          doseStartColor,
          doseEndColor);

  @override
  String toString() {
    return 'TapperSettings(remaining: $remaining, usedToday: $usedToday, lastDose: $lastDose, display: $display, statusUrl: $statusUrl, logUrl: $logUrl, maxBackoffSeconds: $maxBackoffSeconds, maxDose: $maxDose, defaultDose: $defaultDose, confirmThreshold: $confirmThreshold, units: $units, bgColor: $bgColor, barStartColorRemaining: $barStartColorRemaining, barEndColorRemaining: $barEndColorRemaining, barStartColorUsed: $barStartColorUsed, barEndColorUsed: $barEndColorUsed, doseStartColor: $doseStartColor, doseEndColor: $doseEndColor)';
  }


}

/// @nodoc
abstract mixin class _$TapperSettingsCopyWith<$Res> implements $TapperSettingsCopyWith<$Res> {
  factory _$TapperSettingsCopyWith(_TapperSettings value,
      $Res Function(_TapperSettings) _then) = __$TapperSettingsCopyWithImpl;

  @override
  @useResult
  $Res call({
    int remaining, int usedToday, int lastDose, DisplayMode display, String statusUrl, String logUrl, int maxBackoffSeconds, int maxDose, int defaultDose, int confirmThreshold, String units, String bgColor, String barStartColorRemaining, String barEndColorRemaining, String barStartColorUsed, String barEndColorUsed, String doseStartColor, String doseEndColor
  });


}

/// @nodoc
class __$TapperSettingsCopyWithImpl<$Res>
    implements _$TapperSettingsCopyWith<$Res> {
  __$TapperSettingsCopyWithImpl(this._self, this._then);

  final _TapperSettings _self;
  final $Res Function(_TapperSettings) _then;

  /// Create a copy of TapperSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call(
      {Object? remaining = null, Object? usedToday = null, Object? lastDose = null, Object? display = null, Object? statusUrl = null, Object? logUrl = null, Object? maxBackoffSeconds = null, Object? maxDose = null, Object? defaultDose = null, Object? confirmThreshold = null, Object? units = null, Object? bgColor = null, Object? barStartColorRemaining = null, Object? barEndColorRemaining = null, Object? barStartColorUsed = null, Object? barEndColorUsed = null, Object? doseStartColor = null, Object? doseEndColor = null,}) {
    return _then(_TapperSettings(
      remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
      as int,
      usedToday: null == usedToday ? _self.usedToday : usedToday // ignore: cast_nullable_to_non_nullable
      as int,
      lastDose: null == lastDose ? _self.lastDose : lastDose // ignore: cast_nullable_to_non_nullable
      as int,
      display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
      as DisplayMode,
      statusUrl: null == statusUrl ? _self.statusUrl : statusUrl // ignore: cast_nullable_to_non_nullable
      as String,
      logUrl: null == logUrl ? _self.logUrl : logUrl // ignore: cast_nullable_to_non_nullable
      as String,
      maxBackoffSeconds: null == maxBackoffSeconds
          ? _self.maxBackoffSeconds
          : maxBackoffSeconds // ignore: cast_nullable_to_non_nullable
      as int,
      maxDose: null == maxDose ? _self.maxDose : maxDose // ignore: cast_nullable_to_non_nullable
      as int,
      defaultDose: null == defaultDose ? _self.defaultDose : defaultDose // ignore: cast_nullable_to_non_nullable
      as int,
      confirmThreshold: null == confirmThreshold
          ? _self.confirmThreshold
          : confirmThreshold // ignore: cast_nullable_to_non_nullable
      as int,
      units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
      as String,
      bgColor: null == bgColor ? _self.bgColor : bgColor // ignore: cast_nullable_to_non_nullable
      as String,
      barStartColorRemaining: null == barStartColorRemaining
          ? _self.barStartColorRemaining
          : barStartColorRemaining // ignore: cast_nullable_to_non_nullable
      as String,
      barEndColorRemaining: null == barEndColorRemaining
          ? _self.barEndColorRemaining
          : barEndColorRemaining // ignore: cast_nullable_to_non_nullable
      as String,
      barStartColorUsed: null == barStartColorUsed
          ? _self.barStartColorUsed
          : barStartColorUsed // ignore: cast_nullable_to_non_nullable
      as String,
      barEndColorUsed: null == barEndColorUsed
          ? _self.barEndColorUsed
          : barEndColorUsed // ignore: cast_nullable_to_non_nullable
      as String,
      doseStartColor: null == doseStartColor
          ? _self.doseStartColor
          : doseStartColor // ignore: cast_nullable_to_non_nullable
      as String,
      doseEndColor: null == doseEndColor ? _self.doseEndColor : doseEndColor // ignore: cast_nullable_to_non_nullable
      as String,
    ));
  }


}

// dart format on

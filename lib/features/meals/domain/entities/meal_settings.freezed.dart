// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealSettings {

 CalendarView get view; CalendarColors get colors;/// Whether the user has chosen between automatic marking and by hand.
 bool get hasChosenMarking;/// Whether the user has chosen if payments are tracked.
 bool get hasChosenPayments;/// Whether the user wants no notifications on this phone, although their
/// meals would send some.
 bool get hasDeclinedNotifications;
/// Create a copy of MealSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealSettingsCopyWith<MealSettings> get copyWith => _$MealSettingsCopyWithImpl<MealSettings>(this as MealSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealSettings&&(identical(other.view, _this.view) || other.view == _this.view)&&(identical(other.colors, _this.colors) || other.colors == _this.colors)&&(identical(other.hasChosenMarking, _this.hasChosenMarking) || other.hasChosenMarking == _this.hasChosenMarking)&&(identical(other.hasChosenPayments, _this.hasChosenPayments) || other.hasChosenPayments == _this.hasChosenPayments)&&(identical(other.hasDeclinedNotifications, _this.hasDeclinedNotifications) || other.hasDeclinedNotifications == _this.hasDeclinedNotifications));
}


@override
int get hashCode {
  final _this = this as MealSettings;
  return Object.hash(runtimeType,_this.view,_this.colors,_this.hasChosenMarking,_this.hasChosenPayments,_this.hasDeclinedNotifications);
}

@override
String toString() {
  final _this = this as MealSettings;
  return 'MealSettings(view: ${_this.view}, colors: ${_this.colors}, hasChosenMarking: ${_this.hasChosenMarking}, hasChosenPayments: ${_this.hasChosenPayments}, hasDeclinedNotifications: ${_this.hasDeclinedNotifications})';
}


}

/// @nodoc
abstract mixin class $MealSettingsCopyWith<$Res>  {
  factory $MealSettingsCopyWith(MealSettings value, $Res Function(MealSettings) _then) = _$MealSettingsCopyWithImpl;
@useResult
$Res call({
 CalendarView view, CalendarColors colors, bool hasChosenMarking, bool hasChosenPayments, bool hasDeclinedNotifications
});




}
/// @nodoc
class _$MealSettingsCopyWithImpl<$Res>
    implements $MealSettingsCopyWith<$Res> {
  _$MealSettingsCopyWithImpl(this._self, this._then);

  final MealSettings _self;
  final $Res Function(MealSettings) _then;

/// Create a copy of MealSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? view = null,Object? colors = null,Object? hasChosenMarking = null,Object? hasChosenPayments = null,Object? hasDeclinedNotifications = null,}) {
  return _then(MealSettings(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as CalendarView,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as CalendarColors,hasChosenMarking: null == hasChosenMarking ? _self.hasChosenMarking : hasChosenMarking // ignore: cast_nullable_to_non_nullable
as bool,hasChosenPayments: null == hasChosenPayments ? _self.hasChosenPayments : hasChosenPayments // ignore: cast_nullable_to_non_nullable
as bool,hasDeclinedNotifications: null == hasDeclinedNotifications ? _self.hasDeclinedNotifications : hasDeclinedNotifications // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MealSettings].
extension MealSettingsPatterns on MealSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealSettings value)  $default,){
final _that = this;
switch (_that) {
case _MealSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MealSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarView view,  CalendarColors colors,  bool hasChosenMarking,  bool hasChosenPayments,  bool hasDeclinedNotifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealSettings() when $default != null:
return $default(_that.view,_that.colors,_that.hasChosenMarking,_that.hasChosenPayments,_that.hasDeclinedNotifications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarView view,  CalendarColors colors,  bool hasChosenMarking,  bool hasChosenPayments,  bool hasDeclinedNotifications)  $default,) {final _that = this;
switch (_that) {
case _MealSettings():
return $default(_that.view,_that.colors,_that.hasChosenMarking,_that.hasChosenPayments,_that.hasDeclinedNotifications);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarView view,  CalendarColors colors,  bool hasChosenMarking,  bool hasChosenPayments,  bool hasDeclinedNotifications)?  $default,) {final _that = this;
switch (_that) {
case _MealSettings() when $default != null:
return $default(_that.view,_that.colors,_that.hasChosenMarking,_that.hasChosenPayments,_that.hasDeclinedNotifications);case _:
  return null;

}
}

}

/// @nodoc


class _MealSettings implements MealSettings {
  const _MealSettings({this.view = CalendarView.month, this.colors = CalendarColors.vendor, this.hasChosenMarking = false, this.hasChosenPayments = false, this.hasDeclinedNotifications = false});
  

@override@JsonKey() final  CalendarView view;
@override@JsonKey() final  CalendarColors colors;
/// Whether the user has chosen between automatic marking and by hand.
@override@JsonKey() final  bool hasChosenMarking;
/// Whether the user has chosen if payments are tracked.
@override@JsonKey() final  bool hasChosenPayments;
/// Whether the user wants no notifications on this phone, although their
/// meals would send some.
@override@JsonKey() final  bool hasDeclinedNotifications;

/// Create a copy of MealSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealSettingsCopyWith<_MealSettings> get copyWith => __$MealSettingsCopyWithImpl<_MealSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealSettings&&(identical(other.view, view) || other.view == view)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.hasChosenMarking, hasChosenMarking) || other.hasChosenMarking == hasChosenMarking)&&(identical(other.hasChosenPayments, hasChosenPayments) || other.hasChosenPayments == hasChosenPayments)&&(identical(other.hasDeclinedNotifications, hasDeclinedNotifications) || other.hasDeclinedNotifications == hasDeclinedNotifications));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view,colors,hasChosenMarking,hasChosenPayments,hasDeclinedNotifications);
}

@override
String toString() {
    return 'MealSettings(view: $view, colors: $colors, hasChosenMarking: $hasChosenMarking, hasChosenPayments: $hasChosenPayments, hasDeclinedNotifications: $hasDeclinedNotifications)';
}


}

/// @nodoc
abstract mixin class _$MealSettingsCopyWith<$Res> implements $MealSettingsCopyWith<$Res> {
  factory _$MealSettingsCopyWith(_MealSettings value, $Res Function(_MealSettings) _then) = __$MealSettingsCopyWithImpl;
@override @useResult
$Res call({
 CalendarView view, CalendarColors colors, bool hasChosenMarking, bool hasChosenPayments, bool hasDeclinedNotifications
});




}
/// @nodoc
class __$MealSettingsCopyWithImpl<$Res>
    implements _$MealSettingsCopyWith<$Res> {
  __$MealSettingsCopyWithImpl(this._self, this._then);

  final _MealSettings _self;
  final $Res Function(_MealSettings) _then;

/// Create a copy of MealSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? colors = null,Object? hasChosenMarking = null,Object? hasChosenPayments = null,Object? hasDeclinedNotifications = null,}) {
  return _then(_MealSettings(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as CalendarView,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as CalendarColors,hasChosenMarking: null == hasChosenMarking ? _self.hasChosenMarking : hasChosenMarking // ignore: cast_nullable_to_non_nullable
as bool,hasChosenPayments: null == hasChosenPayments ? _self.hasChosenPayments : hasChosenPayments // ignore: cast_nullable_to_non_nullable
as bool,hasDeclinedNotifications: null == hasDeclinedNotifications ? _self.hasDeclinedNotifications : hasDeclinedNotifications // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

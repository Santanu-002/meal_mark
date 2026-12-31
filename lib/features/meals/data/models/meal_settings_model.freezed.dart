// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MealSettingsModel {

 CalendarView get view; CalendarColors get colors; bool get hasChosenMarking; bool get hasChosenPayments; bool get hasDeclinedNotifications;
/// Create a copy of MealSettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealSettingsModelCopyWith<MealSettingsModel> get copyWith => _$MealSettingsModelCopyWithImpl<MealSettingsModel>(this as MealSettingsModel, _$identity);

  /// Serializes this MealSettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealSettingsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealSettingsModel&&(identical(other.view, _this.view) || other.view == _this.view)&&(identical(other.colors, _this.colors) || other.colors == _this.colors)&&(identical(other.hasChosenMarking, _this.hasChosenMarking) || other.hasChosenMarking == _this.hasChosenMarking)&&(identical(other.hasChosenPayments, _this.hasChosenPayments) || other.hasChosenPayments == _this.hasChosenPayments)&&(identical(other.hasDeclinedNotifications, _this.hasDeclinedNotifications) || other.hasDeclinedNotifications == _this.hasDeclinedNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealSettingsModel;
  return Object.hash(runtimeType,_this.view,_this.colors,_this.hasChosenMarking,_this.hasChosenPayments,_this.hasDeclinedNotifications);
}

@override
String toString() {
  final _this = this as MealSettingsModel;
  return 'MealSettingsModel(view: ${_this.view}, colors: ${_this.colors}, hasChosenMarking: ${_this.hasChosenMarking}, hasChosenPayments: ${_this.hasChosenPayments}, hasDeclinedNotifications: ${_this.hasDeclinedNotifications})';
}


}

/// @nodoc
abstract mixin class $MealSettingsModelCopyWith<$Res>  {
  factory $MealSettingsModelCopyWith(MealSettingsModel value, $Res Function(MealSettingsModel) _then) = _$MealSettingsModelCopyWithImpl;
@useResult
$Res call({
 CalendarView view, CalendarColors colors, bool hasChosenMarking, bool hasChosenPayments, bool hasDeclinedNotifications
});




}
/// @nodoc
class _$MealSettingsModelCopyWithImpl<$Res>
    implements $MealSettingsModelCopyWith<$Res> {
  _$MealSettingsModelCopyWithImpl(this._self, this._then);

  final MealSettingsModel _self;
  final $Res Function(MealSettingsModel) _then;

/// Create a copy of MealSettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? view = null,Object? colors = null,Object? hasChosenMarking = null,Object? hasChosenPayments = null,Object? hasDeclinedNotifications = null,}) {
  return _then(MealSettingsModel(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as CalendarView,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as CalendarColors,hasChosenMarking: null == hasChosenMarking ? _self.hasChosenMarking : hasChosenMarking // ignore: cast_nullable_to_non_nullable
as bool,hasChosenPayments: null == hasChosenPayments ? _self.hasChosenPayments : hasChosenPayments // ignore: cast_nullable_to_non_nullable
as bool,hasDeclinedNotifications: null == hasDeclinedNotifications ? _self.hasDeclinedNotifications : hasDeclinedNotifications // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MealSettingsModel].
extension MealSettingsModelPatterns on MealSettingsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealSettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealSettingsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealSettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _MealSettingsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealSettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _MealSettingsModel() when $default != null:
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
case _MealSettingsModel() when $default != null:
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
case _MealSettingsModel():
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
case _MealSettingsModel() when $default != null:
return $default(_that.view,_that.colors,_that.hasChosenMarking,_that.hasChosenPayments,_that.hasDeclinedNotifications);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealSettingsModel extends MealSettingsModel {
  const _MealSettingsModel({required this.view, required this.colors, required this.hasChosenMarking, this.hasChosenPayments = false, this.hasDeclinedNotifications = false}): super._();
  factory _MealSettingsModel.fromJson(Map<String, dynamic> json) => _$MealSettingsModelFromJson(json);

@override final  CalendarView view;
@override final  CalendarColors colors;
@override final  bool hasChosenMarking;
@override@JsonKey() final  bool hasChosenPayments;
@override@JsonKey() final  bool hasDeclinedNotifications;

/// Create a copy of MealSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealSettingsModelCopyWith<_MealSettingsModel> get copyWith => __$MealSettingsModelCopyWithImpl<_MealSettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealSettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealSettingsModel&&(identical(other.view, view) || other.view == view)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.hasChosenMarking, hasChosenMarking) || other.hasChosenMarking == hasChosenMarking)&&(identical(other.hasChosenPayments, hasChosenPayments) || other.hasChosenPayments == hasChosenPayments)&&(identical(other.hasDeclinedNotifications, hasDeclinedNotifications) || other.hasDeclinedNotifications == hasDeclinedNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,view,colors,hasChosenMarking,hasChosenPayments,hasDeclinedNotifications);
}

@override
String toString() {
    return 'MealSettingsModel(view: $view, colors: $colors, hasChosenMarking: $hasChosenMarking, hasChosenPayments: $hasChosenPayments, hasDeclinedNotifications: $hasDeclinedNotifications)';
}


}

/// @nodoc
abstract mixin class _$MealSettingsModelCopyWith<$Res> implements $MealSettingsModelCopyWith<$Res> {
  factory _$MealSettingsModelCopyWith(_MealSettingsModel value, $Res Function(_MealSettingsModel) _then) = __$MealSettingsModelCopyWithImpl;
@override @useResult
$Res call({
 CalendarView view, CalendarColors colors, bool hasChosenMarking, bool hasChosenPayments, bool hasDeclinedNotifications
});




}
/// @nodoc
class __$MealSettingsModelCopyWithImpl<$Res>
    implements _$MealSettingsModelCopyWith<$Res> {
  __$MealSettingsModelCopyWithImpl(this._self, this._then);

  final _MealSettingsModel _self;
  final $Res Function(_MealSettingsModel) _then;

/// Create a copy of MealSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? colors = null,Object? hasChosenMarking = null,Object? hasChosenPayments = null,Object? hasDeclinedNotifications = null,}) {
  return _then(_MealSettingsModel(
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

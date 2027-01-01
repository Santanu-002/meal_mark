// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'holiday_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HolidayDates {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HolidayDates);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HolidayDates()';
}


}

/// @nodoc
class $HolidayDatesCopyWith<$Res>  {
$HolidayDatesCopyWith(HolidayDates _, $Res Function(HolidayDates) __);
}


/// Adds pattern-matching-related methods to [HolidayDates].
extension HolidayDatesPatterns on HolidayDates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HolidayRange value)?  range,TResult Function( MonthlyHoliday value)?  monthly,TResult Function( AlternateHoliday value)?  alternate,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HolidayRange() when range != null:
return range(_that);case MonthlyHoliday() when monthly != null:
return monthly(_that);case AlternateHoliday() when alternate != null:
return alternate(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HolidayRange value)  range,required TResult Function( MonthlyHoliday value)  monthly,required TResult Function( AlternateHoliday value)  alternate,}){
final _that = this;
switch (_that) {
case HolidayRange():
return range(_that);case MonthlyHoliday():
return monthly(_that);case AlternateHoliday():
return alternate(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HolidayRange value)?  range,TResult? Function( MonthlyHoliday value)?  monthly,TResult? Function( AlternateHoliday value)?  alternate,}){
final _that = this;
switch (_that) {
case HolidayRange() when range != null:
return range(_that);case MonthlyHoliday() when monthly != null:
return monthly(_that);case AlternateHoliday() when alternate != null:
return alternate(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime from,  DateTime? to)?  range,TResult Function( int weekday,  Set<int> weeks)?  monthly,TResult Function( DateTime from)?  alternate,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HolidayRange() when range != null:
return range(_that.from,_that.to);case MonthlyHoliday() when monthly != null:
return monthly(_that.weekday,_that.weeks);case AlternateHoliday() when alternate != null:
return alternate(_that.from);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime from,  DateTime? to)  range,required TResult Function( int weekday,  Set<int> weeks)  monthly,required TResult Function( DateTime from)  alternate,}) {final _that = this;
switch (_that) {
case HolidayRange():
return range(_that.from,_that.to);case MonthlyHoliday():
return monthly(_that.weekday,_that.weeks);case AlternateHoliday():
return alternate(_that.from);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime from,  DateTime? to)?  range,TResult? Function( int weekday,  Set<int> weeks)?  monthly,TResult? Function( DateTime from)?  alternate,}) {final _that = this;
switch (_that) {
case HolidayRange() when range != null:
return range(_that.from,_that.to);case MonthlyHoliday() when monthly != null:
return monthly(_that.weekday,_that.weeks);case AlternateHoliday() when alternate != null:
return alternate(_that.from);case _:
  return null;

}
}

}

/// @nodoc


class HolidayRange extends HolidayDates {
  const HolidayRange({required this.from, this.to}): super._();
  

 final  DateTime from;
 final  DateTime? to;

/// Create a copy of HolidayDates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolidayRangeCopyWith<HolidayRange> get copyWith => _$HolidayRangeCopyWithImpl<HolidayRange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HolidayRange&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from,to);
}

@override
String toString() {
    return 'HolidayDates.range(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $HolidayRangeCopyWith<$Res> implements $HolidayDatesCopyWith<$Res> {
  factory $HolidayRangeCopyWith(HolidayRange value, $Res Function(HolidayRange) _then) = _$HolidayRangeCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime? to
});




}
/// @nodoc
class _$HolidayRangeCopyWithImpl<$Res>
    implements $HolidayRangeCopyWith<$Res> {
  _$HolidayRangeCopyWithImpl(this._self, this._then);

  final HolidayRange _self;
  final $Res Function(HolidayRange) _then;

/// Create a copy of HolidayDates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = freezed,}) {
  return _then(HolidayRange(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class MonthlyHoliday extends HolidayDates {
  const MonthlyHoliday({required this.weekday, required  Set<int> weeks}): _weeks = weeks,super._();
  

 final  int weekday;
/// From 1 for the first to [HolidayDates.maxWeeks] for the last.
 final  Set<int> _weeks;
/// From 1 for the first to [HolidayDates.maxWeeks] for the last.
 Set<int> get weeks {
  if (_weeks is EqualUnmodifiableSetView) return _weeks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_weeks);
}


/// Create a copy of HolidayDates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyHolidayCopyWith<MonthlyHoliday> get copyWith => _$MonthlyHolidayCopyWithImpl<MonthlyHoliday>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyHoliday&&(identical(other.weekday, weekday) || other.weekday == weekday)&&const DeepCollectionEquality().equals(other.weeks, _weeks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weekday,const DeepCollectionEquality().hash(_weeks));
}

@override
String toString() {
    return 'HolidayDates.monthly(weekday: $weekday, weeks: $weeks)';
}


}

/// @nodoc
abstract mixin class $MonthlyHolidayCopyWith<$Res> implements $HolidayDatesCopyWith<$Res> {
  factory $MonthlyHolidayCopyWith(MonthlyHoliday value, $Res Function(MonthlyHoliday) _then) = _$MonthlyHolidayCopyWithImpl;
@useResult
$Res call({
 int weekday, Set<int> weeks
});




}
/// @nodoc
class _$MonthlyHolidayCopyWithImpl<$Res>
    implements $MonthlyHolidayCopyWith<$Res> {
  _$MonthlyHolidayCopyWithImpl(this._self, this._then);

  final MonthlyHoliday _self;
  final $Res Function(MonthlyHoliday) _then;

/// Create a copy of HolidayDates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weekday = null,Object? weeks = null,}) {
  return _then(MonthlyHoliday(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,weeks: null == weeks ? _self._weeks : weeks // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

/// @nodoc


class AlternateHoliday extends HolidayDates {
  const AlternateHoliday({required this.from}): super._();
  

 final  DateTime from;

/// Create a copy of HolidayDates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlternateHolidayCopyWith<AlternateHoliday> get copyWith => _$AlternateHolidayCopyWithImpl<AlternateHoliday>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlternateHoliday&&(identical(other.from, from) || other.from == from));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from);
}

@override
String toString() {
    return 'HolidayDates.alternate(from: $from)';
}


}

/// @nodoc
abstract mixin class $AlternateHolidayCopyWith<$Res> implements $HolidayDatesCopyWith<$Res> {
  factory $AlternateHolidayCopyWith(AlternateHoliday value, $Res Function(AlternateHoliday) _then) = _$AlternateHolidayCopyWithImpl;
@useResult
$Res call({
 DateTime from
});




}
/// @nodoc
class _$AlternateHolidayCopyWithImpl<$Res>
    implements $AlternateHolidayCopyWith<$Res> {
  _$AlternateHolidayCopyWithImpl(this._self, this._then);

  final AlternateHoliday _self;
  final $Res Function(AlternateHoliday) _then;

/// Create a copy of HolidayDates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,}) {
  return _then(AlternateHoliday(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$HolidayRule {

 String get id; HolidayDates get dates;/// Only this meal.
 String? get mealId;/// Only meals from this vendor.
 String? get vendorId;/// The time instead of the usual one. Null means no meal.
 int? get minute;
/// Create a copy of HolidayRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolidayRuleCopyWith<HolidayRule> get copyWith => _$HolidayRuleCopyWithImpl<HolidayRule>(this as HolidayRule, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HolidayRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HolidayRule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dates, _this.dates) || other.dates == _this.dates)&&(identical(other.mealId, _this.mealId) || other.mealId == _this.mealId)&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.minute, _this.minute) || other.minute == _this.minute));
}


@override
int get hashCode {
  final _this = this as HolidayRule;
  return Object.hash(runtimeType,_this.id,_this.dates,_this.mealId,_this.vendorId,_this.minute);
}

@override
String toString() {
  final _this = this as HolidayRule;
  return 'HolidayRule(id: ${_this.id}, dates: ${_this.dates}, mealId: ${_this.mealId}, vendorId: ${_this.vendorId}, minute: ${_this.minute})';
}


}

/// @nodoc
abstract mixin class $HolidayRuleCopyWith<$Res>  {
  factory $HolidayRuleCopyWith(HolidayRule value, $Res Function(HolidayRule) _then) = _$HolidayRuleCopyWithImpl;
@useResult
$Res call({
 String id, HolidayDates dates, String? mealId, String? vendorId, int? minute
});


$HolidayDatesCopyWith<$Res> get dates;

}
/// @nodoc
class _$HolidayRuleCopyWithImpl<$Res>
    implements $HolidayRuleCopyWith<$Res> {
  _$HolidayRuleCopyWithImpl(this._self, this._then);

  final HolidayRule _self;
  final $Res Function(HolidayRule) _then;

/// Create a copy of HolidayRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dates = null,Object? mealId = freezed,Object? vendorId = freezed,Object? minute = freezed,}) {
  return _then(HolidayRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dates: null == dates ? _self.dates : dates // ignore: cast_nullable_to_non_nullable
as HolidayDates,mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of HolidayRule
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HolidayDatesCopyWith<$Res> get dates {
  
  return $HolidayDatesCopyWith<$Res>(_self.dates, (value) {
    return _then(_self.copyWith(dates: value));
  });
}
}


/// Adds pattern-matching-related methods to [HolidayRule].
extension HolidayRulePatterns on HolidayRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HolidayRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HolidayRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HolidayRule value)  $default,){
final _that = this;
switch (_that) {
case _HolidayRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HolidayRule value)?  $default,){
final _that = this;
switch (_that) {
case _HolidayRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  HolidayDates dates,  String? mealId,  String? vendorId,  int? minute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HolidayRule() when $default != null:
return $default(_that.id,_that.dates,_that.mealId,_that.vendorId,_that.minute);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  HolidayDates dates,  String? mealId,  String? vendorId,  int? minute)  $default,) {final _that = this;
switch (_that) {
case _HolidayRule():
return $default(_that.id,_that.dates,_that.mealId,_that.vendorId,_that.minute);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  HolidayDates dates,  String? mealId,  String? vendorId,  int? minute)?  $default,) {final _that = this;
switch (_that) {
case _HolidayRule() when $default != null:
return $default(_that.id,_that.dates,_that.mealId,_that.vendorId,_that.minute);case _:
  return null;

}
}

}

/// @nodoc


class _HolidayRule extends HolidayRule {
  const _HolidayRule({required this.id, required this.dates, this.mealId, this.vendorId, this.minute}): super._();
  

@override final  String id;
@override final  HolidayDates dates;
/// Only this meal.
@override final  String? mealId;
/// Only meals from this vendor.
@override final  String? vendorId;
/// The time instead of the usual one. Null means no meal.
@override final  int? minute;

/// Create a copy of HolidayRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HolidayRuleCopyWith<_HolidayRule> get copyWith => __$HolidayRuleCopyWithImpl<_HolidayRule>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HolidayRule&&(identical(other.id, id) || other.id == id)&&(identical(other.dates, dates) || other.dates == dates)&&(identical(other.mealId, mealId) || other.mealId == mealId)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.minute, minute) || other.minute == minute));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,dates,mealId,vendorId,minute);
}

@override
String toString() {
    return 'HolidayRule(id: $id, dates: $dates, mealId: $mealId, vendorId: $vendorId, minute: $minute)';
}


}

/// @nodoc
abstract mixin class _$HolidayRuleCopyWith<$Res> implements $HolidayRuleCopyWith<$Res> {
  factory _$HolidayRuleCopyWith(_HolidayRule value, $Res Function(_HolidayRule) _then) = __$HolidayRuleCopyWithImpl;
@override @useResult
$Res call({
 String id, HolidayDates dates, String? mealId, String? vendorId, int? minute
});


@override $HolidayDatesCopyWith<$Res> get dates;

}
/// @nodoc
class __$HolidayRuleCopyWithImpl<$Res>
    implements _$HolidayRuleCopyWith<$Res> {
  __$HolidayRuleCopyWithImpl(this._self, this._then);

  final _HolidayRule _self;
  final $Res Function(_HolidayRule) _then;

/// Create a copy of HolidayRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dates = null,Object? mealId = freezed,Object? vendorId = freezed,Object? minute = freezed,}) {
  return _then(_HolidayRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dates: null == dates ? _self.dates : dates // ignore: cast_nullable_to_non_nullable
as HolidayDates,mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of HolidayRule
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HolidayDatesCopyWith<$Res> get dates {
  
  return $HolidayDatesCopyWith<$Res>(_self.dates, (value) {
    return _then(_self.copyWith(dates: value));
  });
}
}

// dart format on

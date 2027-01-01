// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealDay {

 String? get vendorId;/// Minutes after midnight, if known.
 int? get minute; bool get isOff;
/// Create a copy of MealDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealDayCopyWith<MealDay> get copyWith => _$MealDayCopyWithImpl<MealDay>(this as MealDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealDay&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.minute, _this.minute) || other.minute == _this.minute)&&(identical(other.isOff, _this.isOff) || other.isOff == _this.isOff));
}


@override
int get hashCode {
  final _this = this as MealDay;
  return Object.hash(runtimeType,_this.vendorId,_this.minute,_this.isOff);
}

@override
String toString() {
  final _this = this as MealDay;
  return 'MealDay(vendorId: ${_this.vendorId}, minute: ${_this.minute}, isOff: ${_this.isOff})';
}


}

/// @nodoc
abstract mixin class $MealDayCopyWith<$Res>  {
  factory $MealDayCopyWith(MealDay value, $Res Function(MealDay) _then) = _$MealDayCopyWithImpl;
@useResult
$Res call({
 String? vendorId, int? minute, bool isOff
});




}
/// @nodoc
class _$MealDayCopyWithImpl<$Res>
    implements $MealDayCopyWith<$Res> {
  _$MealDayCopyWithImpl(this._self, this._then);

  final MealDay _self;
  final $Res Function(MealDay) _then;

/// Create a copy of MealDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vendorId = freezed,Object? minute = freezed,Object? isOff = null,}) {
  return _then(MealDay(
vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,isOff: null == isOff ? _self.isOff : isOff // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MealDay].
extension MealDayPatterns on MealDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealDay value)  $default,){
final _that = this;
switch (_that) {
case _MealDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealDay value)?  $default,){
final _that = this;
switch (_that) {
case _MealDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? vendorId,  int? minute,  bool isOff)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealDay() when $default != null:
return $default(_that.vendorId,_that.minute,_that.isOff);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? vendorId,  int? minute,  bool isOff)  $default,) {final _that = this;
switch (_that) {
case _MealDay():
return $default(_that.vendorId,_that.minute,_that.isOff);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? vendorId,  int? minute,  bool isOff)?  $default,) {final _that = this;
switch (_that) {
case _MealDay() when $default != null:
return $default(_that.vendorId,_that.minute,_that.isOff);case _:
  return null;

}
}

}

/// @nodoc


class _MealDay implements MealDay {
  const _MealDay({this.vendorId, this.minute, this.isOff = false});
  

@override final  String? vendorId;
/// Minutes after midnight, if known.
@override final  int? minute;
@override@JsonKey() final  bool isOff;

/// Create a copy of MealDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealDayCopyWith<_MealDay> get copyWith => __$MealDayCopyWithImpl<_MealDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealDay&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.minute, minute) || other.minute == minute)&&(identical(other.isOff, isOff) || other.isOff == isOff));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vendorId,minute,isOff);
}

@override
String toString() {
    return 'MealDay(vendorId: $vendorId, minute: $minute, isOff: $isOff)';
}


}

/// @nodoc
abstract mixin class _$MealDayCopyWith<$Res> implements $MealDayCopyWith<$Res> {
  factory _$MealDayCopyWith(_MealDay value, $Res Function(_MealDay) _then) = __$MealDayCopyWithImpl;
@override @useResult
$Res call({
 String? vendorId, int? minute, bool isOff
});




}
/// @nodoc
class __$MealDayCopyWithImpl<$Res>
    implements _$MealDayCopyWith<$Res> {
  __$MealDayCopyWithImpl(this._self, this._then);

  final _MealDay _self;
  final $Res Function(_MealDay) _then;

/// Create a copy of MealDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vendorId = freezed,Object? minute = freezed,Object? isOff = null,}) {
  return _then(_MealDay(
vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,isOff: null == isOff ? _self.isOff : isOff // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Meal {

 String get id; String get name; MealIcon get icon;/// The first day it counts from.
 DateTime get startsOn;/// Null if the app chooses it.
 LabelColor? get color;/// Plates are counted in halves, so that one and a half stays exact.
 int get halfPlates;/// A day without a mark means the meal was not taken.
 bool get isBlankNotTaken;/// Marked automatically from here on, in local time. Everything before is
/// finished. Null if the user marks it.
 DateTime? get autoFrom;/// Minutes between the meal and its automatic mark.
 int get autoDelay;/// Tells the user once it is marked automatically.
 bool get notifiesWhenMarked;/// Seven days, from Monday.
 List<MealDay> get days; bool get isArchived;
/// Create a copy of Meal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealCopyWith<Meal> get copyWith => _$MealCopyWithImpl<Meal>(this as Meal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Meal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Meal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.halfPlates, _this.halfPlates) || other.halfPlates == _this.halfPlates)&&(identical(other.isBlankNotTaken, _this.isBlankNotTaken) || other.isBlankNotTaken == _this.isBlankNotTaken)&&(identical(other.autoFrom, _this.autoFrom) || other.autoFrom == _this.autoFrom)&&(identical(other.autoDelay, _this.autoDelay) || other.autoDelay == _this.autoDelay)&&(identical(other.notifiesWhenMarked, _this.notifiesWhenMarked) || other.notifiesWhenMarked == _this.notifiesWhenMarked)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.isArchived, _this.isArchived) || other.isArchived == _this.isArchived));
}


@override
int get hashCode {
  final _this = this as Meal;
  return Object.hash(runtimeType,_this.id,_this.name,_this.icon,_this.startsOn,_this.color,_this.halfPlates,_this.isBlankNotTaken,_this.autoFrom,_this.autoDelay,_this.notifiesWhenMarked,const DeepCollectionEquality().hash(_this.days),_this.isArchived);
}

@override
String toString() {
  final _this = this as Meal;
  return 'Meal(id: ${_this.id}, name: ${_this.name}, icon: ${_this.icon}, startsOn: ${_this.startsOn}, color: ${_this.color}, halfPlates: ${_this.halfPlates}, isBlankNotTaken: ${_this.isBlankNotTaken}, autoFrom: ${_this.autoFrom}, autoDelay: ${_this.autoDelay}, notifiesWhenMarked: ${_this.notifiesWhenMarked}, days: ${_this.days}, isArchived: ${_this.isArchived})';
}


}

/// @nodoc
abstract mixin class $MealCopyWith<$Res>  {
  factory $MealCopyWith(Meal value, $Res Function(Meal) _then) = _$MealCopyWithImpl;
@useResult
$Res call({
 String id, String name, MealIcon icon, DateTime startsOn, LabelColor? color, int halfPlates, bool isBlankNotTaken, DateTime? autoFrom, int autoDelay, bool notifiesWhenMarked, List<MealDay> days, bool isArchived
});




}
/// @nodoc
class _$MealCopyWithImpl<$Res>
    implements $MealCopyWith<$Res> {
  _$MealCopyWithImpl(this._self, this._then);

  final Meal _self;
  final $Res Function(Meal) _then;

/// Create a copy of Meal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? startsOn = null,Object? color = freezed,Object? halfPlates = null,Object? isBlankNotTaken = null,Object? autoFrom = freezed,Object? autoDelay = null,Object? notifiesWhenMarked = null,Object? days = null,Object? isArchived = null,}) {
  return _then(Meal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as MealIcon,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as LabelColor?,halfPlates: null == halfPlates ? _self.halfPlates : halfPlates // ignore: cast_nullable_to_non_nullable
as int,isBlankNotTaken: null == isBlankNotTaken ? _self.isBlankNotTaken : isBlankNotTaken // ignore: cast_nullable_to_non_nullable
as bool,autoFrom: freezed == autoFrom ? _self.autoFrom : autoFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifiesWhenMarked: null == notifiesWhenMarked ? _self.notifiesWhenMarked : notifiesWhenMarked // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<MealDay>,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Meal].
extension MealPatterns on Meal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Meal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Meal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Meal value)  $default,){
final _that = this;
switch (_that) {
case _Meal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Meal value)?  $default,){
final _that = this;
switch (_that) {
case _Meal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  MealIcon icon,  DateTime startsOn,  LabelColor? color,  int halfPlates,  bool isBlankNotTaken,  DateTime? autoFrom,  int autoDelay,  bool notifiesWhenMarked,  List<MealDay> days,  bool isArchived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Meal() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.startsOn,_that.color,_that.halfPlates,_that.isBlankNotTaken,_that.autoFrom,_that.autoDelay,_that.notifiesWhenMarked,_that.days,_that.isArchived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  MealIcon icon,  DateTime startsOn,  LabelColor? color,  int halfPlates,  bool isBlankNotTaken,  DateTime? autoFrom,  int autoDelay,  bool notifiesWhenMarked,  List<MealDay> days,  bool isArchived)  $default,) {final _that = this;
switch (_that) {
case _Meal():
return $default(_that.id,_that.name,_that.icon,_that.startsOn,_that.color,_that.halfPlates,_that.isBlankNotTaken,_that.autoFrom,_that.autoDelay,_that.notifiesWhenMarked,_that.days,_that.isArchived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  MealIcon icon,  DateTime startsOn,  LabelColor? color,  int halfPlates,  bool isBlankNotTaken,  DateTime? autoFrom,  int autoDelay,  bool notifiesWhenMarked,  List<MealDay> days,  bool isArchived)?  $default,) {final _that = this;
switch (_that) {
case _Meal() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.startsOn,_that.color,_that.halfPlates,_that.isBlankNotTaken,_that.autoFrom,_that.autoDelay,_that.notifiesWhenMarked,_that.days,_that.isArchived);case _:
  return null;

}
}

}

/// @nodoc


class _Meal extends Meal {
  const _Meal({required this.id, required this.name, required this.icon, required this.startsOn, this.color, this.halfPlates = Meal.onePlate, this.isBlankNotTaken = true, this.autoFrom, this.autoDelay = Meal.usualAutoDelay, this.notifiesWhenMarked = false,  List<MealDay> days = Meal.everyDay, this.isArchived = false}): _days = days,super._();
  

@override final  String id;
@override final  String name;
@override final  MealIcon icon;
/// The first day it counts from.
@override final  DateTime startsOn;
/// Null if the app chooses it.
@override final  LabelColor? color;
/// Plates are counted in halves, so that one and a half stays exact.
@override@JsonKey() final  int halfPlates;
/// A day without a mark means the meal was not taken.
@override@JsonKey() final  bool isBlankNotTaken;
/// Marked automatically from here on, in local time. Everything before is
/// finished. Null if the user marks it.
@override final  DateTime? autoFrom;
/// Minutes between the meal and its automatic mark.
@override@JsonKey() final  int autoDelay;
/// Tells the user once it is marked automatically.
@override@JsonKey() final  bool notifiesWhenMarked;
/// Seven days, from Monday.
 final  List<MealDay> _days;
/// Seven days, from Monday.
@override@JsonKey() List<MealDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override@JsonKey() final  bool isArchived;

/// Create a copy of Meal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealCopyWith<_Meal> get copyWith => __$MealCopyWithImpl<_Meal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Meal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.color, color) || other.color == color)&&(identical(other.halfPlates, halfPlates) || other.halfPlates == halfPlates)&&(identical(other.isBlankNotTaken, isBlankNotTaken) || other.isBlankNotTaken == isBlankNotTaken)&&(identical(other.autoFrom, autoFrom) || other.autoFrom == autoFrom)&&(identical(other.autoDelay, autoDelay) || other.autoDelay == autoDelay)&&(identical(other.notifiesWhenMarked, notifiesWhenMarked) || other.notifiesWhenMarked == notifiesWhenMarked)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,icon,startsOn,color,halfPlates,isBlankNotTaken,autoFrom,autoDelay,notifiesWhenMarked,const DeepCollectionEquality().hash(_days),isArchived);
}

@override
String toString() {
    return 'Meal(id: $id, name: $name, icon: $icon, startsOn: $startsOn, color: $color, halfPlates: $halfPlates, isBlankNotTaken: $isBlankNotTaken, autoFrom: $autoFrom, autoDelay: $autoDelay, notifiesWhenMarked: $notifiesWhenMarked, days: $days, isArchived: $isArchived)';
}


}

/// @nodoc
abstract mixin class _$MealCopyWith<$Res> implements $MealCopyWith<$Res> {
  factory _$MealCopyWith(_Meal value, $Res Function(_Meal) _then) = __$MealCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, MealIcon icon, DateTime startsOn, LabelColor? color, int halfPlates, bool isBlankNotTaken, DateTime? autoFrom, int autoDelay, bool notifiesWhenMarked, List<MealDay> days, bool isArchived
});




}
/// @nodoc
class __$MealCopyWithImpl<$Res>
    implements _$MealCopyWith<$Res> {
  __$MealCopyWithImpl(this._self, this._then);

  final _Meal _self;
  final $Res Function(_Meal) _then;

/// Create a copy of Meal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? startsOn = null,Object? color = freezed,Object? halfPlates = null,Object? isBlankNotTaken = null,Object? autoFrom = freezed,Object? autoDelay = null,Object? notifiesWhenMarked = null,Object? days = null,Object? isArchived = null,}) {
  return _then(_Meal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as MealIcon,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as LabelColor?,halfPlates: null == halfPlates ? _self.halfPlates : halfPlates // ignore: cast_nullable_to_non_nullable
as int,isBlankNotTaken: null == isBlankNotTaken ? _self.isBlankNotTaken : isBlankNotTaken // ignore: cast_nullable_to_non_nullable
as bool,autoFrom: freezed == autoFrom ? _self.autoFrom : autoFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifiesWhenMarked: null == notifiesWhenMarked ? _self.notifiesWhenMarked : notifiesWhenMarked // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<MealDay>,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

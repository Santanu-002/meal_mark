// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_mark.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealMark {

 String get mealId; DateTime get date; MarkStatus get status; int get halfPlates; String? get vendorId;/// When it was planned for, in minutes after midnight, if known.
 int? get minute;/// Marked by the app, and not changed by the user since.
 bool get isAutomatic;/// The price of a plate, if it was not the usual one.
 int? get pricePaise;/// Skipped, but still to be paid for.
 bool get isCharged;
/// Create a copy of MealMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealMarkCopyWith<MealMark> get copyWith => _$MealMarkCopyWithImpl<MealMark>(this as MealMark, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealMark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealMark&&(identical(other.mealId, _this.mealId) || other.mealId == _this.mealId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.halfPlates, _this.halfPlates) || other.halfPlates == _this.halfPlates)&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.minute, _this.minute) || other.minute == _this.minute)&&(identical(other.isAutomatic, _this.isAutomatic) || other.isAutomatic == _this.isAutomatic)&&(identical(other.pricePaise, _this.pricePaise) || other.pricePaise == _this.pricePaise)&&(identical(other.isCharged, _this.isCharged) || other.isCharged == _this.isCharged));
}


@override
int get hashCode {
  final _this = this as MealMark;
  return Object.hash(runtimeType,_this.mealId,_this.date,_this.status,_this.halfPlates,_this.vendorId,_this.minute,_this.isAutomatic,_this.pricePaise,_this.isCharged);
}

@override
String toString() {
  final _this = this as MealMark;
  return 'MealMark(mealId: ${_this.mealId}, date: ${_this.date}, status: ${_this.status}, halfPlates: ${_this.halfPlates}, vendorId: ${_this.vendorId}, minute: ${_this.minute}, isAutomatic: ${_this.isAutomatic}, pricePaise: ${_this.pricePaise}, isCharged: ${_this.isCharged})';
}


}

/// @nodoc
abstract mixin class $MealMarkCopyWith<$Res>  {
  factory $MealMarkCopyWith(MealMark value, $Res Function(MealMark) _then) = _$MealMarkCopyWithImpl;
@useResult
$Res call({
 String mealId, DateTime date, MarkStatus status, int halfPlates, String? vendorId, int? minute, bool isAutomatic, int? pricePaise, bool isCharged
});




}
/// @nodoc
class _$MealMarkCopyWithImpl<$Res>
    implements $MealMarkCopyWith<$Res> {
  _$MealMarkCopyWithImpl(this._self, this._then);

  final MealMark _self;
  final $Res Function(MealMark) _then;

/// Create a copy of MealMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mealId = null,Object? date = null,Object? status = null,Object? halfPlates = null,Object? vendorId = freezed,Object? minute = freezed,Object? isAutomatic = null,Object? pricePaise = freezed,Object? isCharged = null,}) {
  return _then(MealMark(
mealId: null == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MarkStatus,halfPlates: null == halfPlates ? _self.halfPlates : halfPlates // ignore: cast_nullable_to_non_nullable
as int,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,pricePaise: freezed == pricePaise ? _self.pricePaise : pricePaise // ignore: cast_nullable_to_non_nullable
as int?,isCharged: null == isCharged ? _self.isCharged : isCharged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MealMark].
extension MealMarkPatterns on MealMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealMark value)  $default,){
final _that = this;
switch (_that) {
case _MealMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealMark value)?  $default,){
final _that = this;
switch (_that) {
case _MealMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mealId,  DateTime date,  MarkStatus status,  int halfPlates,  String? vendorId,  int? minute,  bool isAutomatic,  int? pricePaise,  bool isCharged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealMark() when $default != null:
return $default(_that.mealId,_that.date,_that.status,_that.halfPlates,_that.vendorId,_that.minute,_that.isAutomatic,_that.pricePaise,_that.isCharged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mealId,  DateTime date,  MarkStatus status,  int halfPlates,  String? vendorId,  int? minute,  bool isAutomatic,  int? pricePaise,  bool isCharged)  $default,) {final _that = this;
switch (_that) {
case _MealMark():
return $default(_that.mealId,_that.date,_that.status,_that.halfPlates,_that.vendorId,_that.minute,_that.isAutomatic,_that.pricePaise,_that.isCharged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mealId,  DateTime date,  MarkStatus status,  int halfPlates,  String? vendorId,  int? minute,  bool isAutomatic,  int? pricePaise,  bool isCharged)?  $default,) {final _that = this;
switch (_that) {
case _MealMark() when $default != null:
return $default(_that.mealId,_that.date,_that.status,_that.halfPlates,_that.vendorId,_that.minute,_that.isAutomatic,_that.pricePaise,_that.isCharged);case _:
  return null;

}
}

}

/// @nodoc


class _MealMark extends MealMark {
  const _MealMark({required this.mealId, required this.date, required this.status, required this.halfPlates, this.vendorId, this.minute, this.isAutomatic = false, this.pricePaise, this.isCharged = false}): super._();
  

@override final  String mealId;
@override final  DateTime date;
@override final  MarkStatus status;
@override final  int halfPlates;
@override final  String? vendorId;
/// When it was planned for, in minutes after midnight, if known.
@override final  int? minute;
/// Marked by the app, and not changed by the user since.
@override@JsonKey() final  bool isAutomatic;
/// The price of a plate, if it was not the usual one.
@override final  int? pricePaise;
/// Skipped, but still to be paid for.
@override@JsonKey() final  bool isCharged;

/// Create a copy of MealMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealMarkCopyWith<_MealMark> get copyWith => __$MealMarkCopyWithImpl<_MealMark>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealMark&&(identical(other.mealId, mealId) || other.mealId == mealId)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status)&&(identical(other.halfPlates, halfPlates) || other.halfPlates == halfPlates)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.minute, minute) || other.minute == minute)&&(identical(other.isAutomatic, isAutomatic) || other.isAutomatic == isAutomatic)&&(identical(other.pricePaise, pricePaise) || other.pricePaise == pricePaise)&&(identical(other.isCharged, isCharged) || other.isCharged == isCharged));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mealId,date,status,halfPlates,vendorId,minute,isAutomatic,pricePaise,isCharged);
}

@override
String toString() {
    return 'MealMark(mealId: $mealId, date: $date, status: $status, halfPlates: $halfPlates, vendorId: $vendorId, minute: $minute, isAutomatic: $isAutomatic, pricePaise: $pricePaise, isCharged: $isCharged)';
}


}

/// @nodoc
abstract mixin class _$MealMarkCopyWith<$Res> implements $MealMarkCopyWith<$Res> {
  factory _$MealMarkCopyWith(_MealMark value, $Res Function(_MealMark) _then) = __$MealMarkCopyWithImpl;
@override @useResult
$Res call({
 String mealId, DateTime date, MarkStatus status, int halfPlates, String? vendorId, int? minute, bool isAutomatic, int? pricePaise, bool isCharged
});




}
/// @nodoc
class __$MealMarkCopyWithImpl<$Res>
    implements _$MealMarkCopyWith<$Res> {
  __$MealMarkCopyWithImpl(this._self, this._then);

  final _MealMark _self;
  final $Res Function(_MealMark) _then;

/// Create a copy of MealMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mealId = null,Object? date = null,Object? status = null,Object? halfPlates = null,Object? vendorId = freezed,Object? minute = freezed,Object? isAutomatic = null,Object? pricePaise = freezed,Object? isCharged = null,}) {
  return _then(_MealMark(
mealId: null == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MarkStatus,halfPlates: null == halfPlates ? _self.halfPlates : halfPlates // ignore: cast_nullable_to_non_nullable
as int,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,pricePaise: freezed == pricePaise ? _self.pricePaise : pricePaise // ignore: cast_nullable_to_non_nullable
as int?,isCharged: null == isCharged ? _self.isCharged : isCharged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

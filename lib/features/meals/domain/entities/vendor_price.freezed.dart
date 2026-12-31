// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_price.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VendorPrice {

 String get id; String get vendorId;/// Null for every meal without its own price.
 String? get mealId;/// From 1 for Monday, on a menu. Null for every day.
 int? get weekday; DateTime get startsOn;/// The last day it applies, if any.
 DateTime? get endsOn; int get pricePaise;/// What is served.
 String? get dish;
/// Create a copy of VendorPrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VendorPriceCopyWith<VendorPrice> get copyWith => _$VendorPriceCopyWithImpl<VendorPrice>(this as VendorPrice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VendorPrice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VendorPrice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.mealId, _this.mealId) || other.mealId == _this.mealId)&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn)&&(identical(other.pricePaise, _this.pricePaise) || other.pricePaise == _this.pricePaise)&&(identical(other.dish, _this.dish) || other.dish == _this.dish));
}


@override
int get hashCode {
  final _this = this as VendorPrice;
  return Object.hash(runtimeType,_this.id,_this.vendorId,_this.mealId,_this.weekday,_this.startsOn,_this.endsOn,_this.pricePaise,_this.dish);
}

@override
String toString() {
  final _this = this as VendorPrice;
  return 'VendorPrice(id: ${_this.id}, vendorId: ${_this.vendorId}, mealId: ${_this.mealId}, weekday: ${_this.weekday}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, pricePaise: ${_this.pricePaise}, dish: ${_this.dish})';
}


}

/// @nodoc
abstract mixin class $VendorPriceCopyWith<$Res>  {
  factory $VendorPriceCopyWith(VendorPrice value, $Res Function(VendorPrice) _then) = _$VendorPriceCopyWithImpl;
@useResult
$Res call({
 String id, String vendorId, String? mealId, int? weekday, DateTime startsOn, DateTime? endsOn, int pricePaise, String? dish
});




}
/// @nodoc
class _$VendorPriceCopyWithImpl<$Res>
    implements $VendorPriceCopyWith<$Res> {
  _$VendorPriceCopyWithImpl(this._self, this._then);

  final VendorPrice _self;
  final $Res Function(VendorPrice) _then;

/// Create a copy of VendorPrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? vendorId = null,Object? mealId = freezed,Object? weekday = freezed,Object? startsOn = null,Object? endsOn = freezed,Object? pricePaise = null,Object? dish = freezed,}) {
  return _then(VendorPrice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,weekday: freezed == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int?,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,pricePaise: null == pricePaise ? _self.pricePaise : pricePaise // ignore: cast_nullable_to_non_nullable
as int,dish: freezed == dish ? _self.dish : dish // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VendorPrice].
extension VendorPricePatterns on VendorPrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VendorPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VendorPrice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VendorPrice value)  $default,){
final _that = this;
switch (_that) {
case _VendorPrice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VendorPrice value)?  $default,){
final _that = this;
switch (_that) {
case _VendorPrice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String vendorId,  String? mealId,  int? weekday,  DateTime startsOn,  DateTime? endsOn,  int pricePaise,  String? dish)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VendorPrice() when $default != null:
return $default(_that.id,_that.vendorId,_that.mealId,_that.weekday,_that.startsOn,_that.endsOn,_that.pricePaise,_that.dish);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String vendorId,  String? mealId,  int? weekday,  DateTime startsOn,  DateTime? endsOn,  int pricePaise,  String? dish)  $default,) {final _that = this;
switch (_that) {
case _VendorPrice():
return $default(_that.id,_that.vendorId,_that.mealId,_that.weekday,_that.startsOn,_that.endsOn,_that.pricePaise,_that.dish);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String vendorId,  String? mealId,  int? weekday,  DateTime startsOn,  DateTime? endsOn,  int pricePaise,  String? dish)?  $default,) {final _that = this;
switch (_that) {
case _VendorPrice() when $default != null:
return $default(_that.id,_that.vendorId,_that.mealId,_that.weekday,_that.startsOn,_that.endsOn,_that.pricePaise,_that.dish);case _:
  return null;

}
}

}

/// @nodoc


class _VendorPrice extends VendorPrice {
  const _VendorPrice({required this.id, required this.vendorId, this.mealId, this.weekday, required this.startsOn, this.endsOn, required this.pricePaise, this.dish}): super._();
  

@override final  String id;
@override final  String vendorId;
/// Null for every meal without its own price.
@override final  String? mealId;
/// From 1 for Monday, on a menu. Null for every day.
@override final  int? weekday;
@override final  DateTime startsOn;
/// The last day it applies, if any.
@override final  DateTime? endsOn;
@override final  int pricePaise;
/// What is served.
@override final  String? dish;

/// Create a copy of VendorPrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VendorPriceCopyWith<_VendorPrice> get copyWith => __$VendorPriceCopyWithImpl<_VendorPrice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VendorPrice&&(identical(other.id, id) || other.id == id)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.mealId, mealId) || other.mealId == mealId)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.pricePaise, pricePaise) || other.pricePaise == pricePaise)&&(identical(other.dish, dish) || other.dish == dish));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,vendorId,mealId,weekday,startsOn,endsOn,pricePaise,dish);
}

@override
String toString() {
    return 'VendorPrice(id: $id, vendorId: $vendorId, mealId: $mealId, weekday: $weekday, startsOn: $startsOn, endsOn: $endsOn, pricePaise: $pricePaise, dish: $dish)';
}


}

/// @nodoc
abstract mixin class _$VendorPriceCopyWith<$Res> implements $VendorPriceCopyWith<$Res> {
  factory _$VendorPriceCopyWith(_VendorPrice value, $Res Function(_VendorPrice) _then) = __$VendorPriceCopyWithImpl;
@override @useResult
$Res call({
 String id, String vendorId, String? mealId, int? weekday, DateTime startsOn, DateTime? endsOn, int pricePaise, String? dish
});




}
/// @nodoc
class __$VendorPriceCopyWithImpl<$Res>
    implements _$VendorPriceCopyWith<$Res> {
  __$VendorPriceCopyWithImpl(this._self, this._then);

  final _VendorPrice _self;
  final $Res Function(_VendorPrice) _then;

/// Create a copy of VendorPrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? vendorId = null,Object? mealId = freezed,Object? weekday = freezed,Object? startsOn = null,Object? endsOn = freezed,Object? pricePaise = null,Object? dish = freezed,}) {
  return _then(_VendorPrice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,weekday: freezed == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int?,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,pricePaise: null == pricePaise ? _self.pricePaise : pricePaise // ignore: cast_nullable_to_non_nullable
as int,dish: freezed == dish ? _self.dish : dish // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

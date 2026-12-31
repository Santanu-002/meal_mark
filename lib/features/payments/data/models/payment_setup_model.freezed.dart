// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_setup_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentSetupModel {

 String get vendorId; DateTime get countFrom; DateTime get billFrom; Charging get charging; int? get pricePaise; BillCycle get cycle; int get cycleDays; PaidAnswer? get paid; int? get paidPaise; DateTime? get paidOn; DateTime? get useFrom; int? get leftPaise; int? get owedPaise;
/// Create a copy of PaymentSetupModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentSetupModelCopyWith<PaymentSetupModel> get copyWith => _$PaymentSetupModelCopyWithImpl<PaymentSetupModel>(this as PaymentSetupModel, _$identity);

  /// Serializes this PaymentSetupModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentSetupModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentSetupModel&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.countFrom, _this.countFrom) || other.countFrom == _this.countFrom)&&(identical(other.billFrom, _this.billFrom) || other.billFrom == _this.billFrom)&&(identical(other.charging, _this.charging) || other.charging == _this.charging)&&(identical(other.pricePaise, _this.pricePaise) || other.pricePaise == _this.pricePaise)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.cycleDays, _this.cycleDays) || other.cycleDays == _this.cycleDays)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.paidPaise, _this.paidPaise) || other.paidPaise == _this.paidPaise)&&(identical(other.paidOn, _this.paidOn) || other.paidOn == _this.paidOn)&&(identical(other.useFrom, _this.useFrom) || other.useFrom == _this.useFrom)&&(identical(other.leftPaise, _this.leftPaise) || other.leftPaise == _this.leftPaise)&&(identical(other.owedPaise, _this.owedPaise) || other.owedPaise == _this.owedPaise));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentSetupModel;
  return Object.hash(runtimeType,_this.vendorId,_this.countFrom,_this.billFrom,_this.charging,_this.pricePaise,_this.cycle,_this.cycleDays,_this.paid,_this.paidPaise,_this.paidOn,_this.useFrom,_this.leftPaise,_this.owedPaise);
}

@override
String toString() {
  final _this = this as PaymentSetupModel;
  return 'PaymentSetupModel(vendorId: ${_this.vendorId}, countFrom: ${_this.countFrom}, billFrom: ${_this.billFrom}, charging: ${_this.charging}, pricePaise: ${_this.pricePaise}, cycle: ${_this.cycle}, cycleDays: ${_this.cycleDays}, paid: ${_this.paid}, paidPaise: ${_this.paidPaise}, paidOn: ${_this.paidOn}, useFrom: ${_this.useFrom}, leftPaise: ${_this.leftPaise}, owedPaise: ${_this.owedPaise})';
}


}

/// @nodoc
abstract mixin class $PaymentSetupModelCopyWith<$Res>  {
  factory $PaymentSetupModelCopyWith(PaymentSetupModel value, $Res Function(PaymentSetupModel) _then) = _$PaymentSetupModelCopyWithImpl;
@useResult
$Res call({
 String vendorId, DateTime countFrom, DateTime billFrom, Charging charging, int? pricePaise, BillCycle cycle, int cycleDays, PaidAnswer? paid, int? paidPaise, DateTime? paidOn, DateTime? useFrom, int? leftPaise, int? owedPaise
});




}
/// @nodoc
class _$PaymentSetupModelCopyWithImpl<$Res>
    implements $PaymentSetupModelCopyWith<$Res> {
  _$PaymentSetupModelCopyWithImpl(this._self, this._then);

  final PaymentSetupModel _self;
  final $Res Function(PaymentSetupModel) _then;

/// Create a copy of PaymentSetupModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vendorId = null,Object? countFrom = null,Object? billFrom = null,Object? charging = null,Object? pricePaise = freezed,Object? cycle = null,Object? cycleDays = null,Object? paid = freezed,Object? paidPaise = freezed,Object? paidOn = freezed,Object? useFrom = freezed,Object? leftPaise = freezed,Object? owedPaise = freezed,}) {
  return _then(PaymentSetupModel(
vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,countFrom: null == countFrom ? _self.countFrom : countFrom // ignore: cast_nullable_to_non_nullable
as DateTime,billFrom: null == billFrom ? _self.billFrom : billFrom // ignore: cast_nullable_to_non_nullable
as DateTime,charging: null == charging ? _self.charging : charging // ignore: cast_nullable_to_non_nullable
as Charging,pricePaise: freezed == pricePaise ? _self.pricePaise : pricePaise // ignore: cast_nullable_to_non_nullable
as int?,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillCycle,cycleDays: null == cycleDays ? _self.cycleDays : cycleDays // ignore: cast_nullable_to_non_nullable
as int,paid: freezed == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as PaidAnswer?,paidPaise: freezed == paidPaise ? _self.paidPaise : paidPaise // ignore: cast_nullable_to_non_nullable
as int?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as DateTime?,useFrom: freezed == useFrom ? _self.useFrom : useFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,leftPaise: freezed == leftPaise ? _self.leftPaise : leftPaise // ignore: cast_nullable_to_non_nullable
as int?,owedPaise: freezed == owedPaise ? _self.owedPaise : owedPaise // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentSetupModel].
extension PaymentSetupModelPatterns on PaymentSetupModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentSetupModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentSetupModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentSetupModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentSetupModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentSetupModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentSetupModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  Charging charging,  int? pricePaise,  BillCycle cycle,  int cycleDays,  PaidAnswer? paid,  int? paidPaise,  DateTime? paidOn,  DateTime? useFrom,  int? leftPaise,  int? owedPaise)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentSetupModel() when $default != null:
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.charging,_that.pricePaise,_that.cycle,_that.cycleDays,_that.paid,_that.paidPaise,_that.paidOn,_that.useFrom,_that.leftPaise,_that.owedPaise);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  Charging charging,  int? pricePaise,  BillCycle cycle,  int cycleDays,  PaidAnswer? paid,  int? paidPaise,  DateTime? paidOn,  DateTime? useFrom,  int? leftPaise,  int? owedPaise)  $default,) {final _that = this;
switch (_that) {
case _PaymentSetupModel():
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.charging,_that.pricePaise,_that.cycle,_that.cycleDays,_that.paid,_that.paidPaise,_that.paidOn,_that.useFrom,_that.leftPaise,_that.owedPaise);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  Charging charging,  int? pricePaise,  BillCycle cycle,  int cycleDays,  PaidAnswer? paid,  int? paidPaise,  DateTime? paidOn,  DateTime? useFrom,  int? leftPaise,  int? owedPaise)?  $default,) {final _that = this;
switch (_that) {
case _PaymentSetupModel() when $default != null:
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.charging,_that.pricePaise,_that.cycle,_that.cycleDays,_that.paid,_that.paidPaise,_that.paidOn,_that.useFrom,_that.leftPaise,_that.owedPaise);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentSetupModel extends PaymentSetupModel {
  const _PaymentSetupModel({required this.vendorId, required this.countFrom, required this.billFrom, required this.charging, this.pricePaise, required this.cycle, required this.cycleDays, this.paid, this.paidPaise, this.paidOn, this.useFrom, this.leftPaise, this.owedPaise}): super._();
  factory _PaymentSetupModel.fromJson(Map<String, dynamic> json) => _$PaymentSetupModelFromJson(json);

@override final  String vendorId;
@override final  DateTime countFrom;
@override final  DateTime billFrom;
@override final  Charging charging;
@override final  int? pricePaise;
@override final  BillCycle cycle;
@override final  int cycleDays;
@override final  PaidAnswer? paid;
@override final  int? paidPaise;
@override final  DateTime? paidOn;
@override final  DateTime? useFrom;
@override final  int? leftPaise;
@override final  int? owedPaise;

/// Create a copy of PaymentSetupModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentSetupModelCopyWith<_PaymentSetupModel> get copyWith => __$PaymentSetupModelCopyWithImpl<_PaymentSetupModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentSetupModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentSetupModel&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.countFrom, countFrom) || other.countFrom == countFrom)&&(identical(other.billFrom, billFrom) || other.billFrom == billFrom)&&(identical(other.charging, charging) || other.charging == charging)&&(identical(other.pricePaise, pricePaise) || other.pricePaise == pricePaise)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.cycleDays, cycleDays) || other.cycleDays == cycleDays)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paidPaise, paidPaise) || other.paidPaise == paidPaise)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&(identical(other.useFrom, useFrom) || other.useFrom == useFrom)&&(identical(other.leftPaise, leftPaise) || other.leftPaise == leftPaise)&&(identical(other.owedPaise, owedPaise) || other.owedPaise == owedPaise));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,vendorId,countFrom,billFrom,charging,pricePaise,cycle,cycleDays,paid,paidPaise,paidOn,useFrom,leftPaise,owedPaise);
}

@override
String toString() {
    return 'PaymentSetupModel(vendorId: $vendorId, countFrom: $countFrom, billFrom: $billFrom, charging: $charging, pricePaise: $pricePaise, cycle: $cycle, cycleDays: $cycleDays, paid: $paid, paidPaise: $paidPaise, paidOn: $paidOn, useFrom: $useFrom, leftPaise: $leftPaise, owedPaise: $owedPaise)';
}


}

/// @nodoc
abstract mixin class _$PaymentSetupModelCopyWith<$Res> implements $PaymentSetupModelCopyWith<$Res> {
  factory _$PaymentSetupModelCopyWith(_PaymentSetupModel value, $Res Function(_PaymentSetupModel) _then) = __$PaymentSetupModelCopyWithImpl;
@override @useResult
$Res call({
 String vendorId, DateTime countFrom, DateTime billFrom, Charging charging, int? pricePaise, BillCycle cycle, int cycleDays, PaidAnswer? paid, int? paidPaise, DateTime? paidOn, DateTime? useFrom, int? leftPaise, int? owedPaise
});




}
/// @nodoc
class __$PaymentSetupModelCopyWithImpl<$Res>
    implements _$PaymentSetupModelCopyWith<$Res> {
  __$PaymentSetupModelCopyWithImpl(this._self, this._then);

  final _PaymentSetupModel _self;
  final $Res Function(_PaymentSetupModel) _then;

/// Create a copy of PaymentSetupModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vendorId = null,Object? countFrom = null,Object? billFrom = null,Object? charging = null,Object? pricePaise = freezed,Object? cycle = null,Object? cycleDays = null,Object? paid = freezed,Object? paidPaise = freezed,Object? paidOn = freezed,Object? useFrom = freezed,Object? leftPaise = freezed,Object? owedPaise = freezed,}) {
  return _then(_PaymentSetupModel(
vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,countFrom: null == countFrom ? _self.countFrom : countFrom // ignore: cast_nullable_to_non_nullable
as DateTime,billFrom: null == billFrom ? _self.billFrom : billFrom // ignore: cast_nullable_to_non_nullable
as DateTime,charging: null == charging ? _self.charging : charging // ignore: cast_nullable_to_non_nullable
as Charging,pricePaise: freezed == pricePaise ? _self.pricePaise : pricePaise // ignore: cast_nullable_to_non_nullable
as int?,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillCycle,cycleDays: null == cycleDays ? _self.cycleDays : cycleDays // ignore: cast_nullable_to_non_nullable
as int,paid: freezed == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as PaidAnswer?,paidPaise: freezed == paidPaise ? _self.paidPaise : paidPaise // ignore: cast_nullable_to_non_nullable
as int?,paidOn: freezed == paidOn ? _self.paidOn : paidOn // ignore: cast_nullable_to_non_nullable
as DateTime?,useFrom: freezed == useFrom ? _self.useFrom : useFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,leftPaise: freezed == leftPaise ? _self.leftPaise : leftPaise // ignore: cast_nullable_to_non_nullable
as int?,owedPaise: freezed == owedPaise ? _self.owedPaise : owedPaise // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on

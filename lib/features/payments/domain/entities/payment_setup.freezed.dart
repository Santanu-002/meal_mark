// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_setup.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentSetup {

 String get vendorId;/// Meals before it do not count.
 DateTime get countFrom;/// Any day on which a bill starts.
 DateTime get billFrom; Charging get charging;/// Of a plate or of each bill, depending on [charging].
 int? get pricePaise; BillCycle get cycle; int get cycleDays; PaidAnswer? get paid; int? get paidPaise; DateTime? get paidOn; DateTime? get useFrom; int? get owedPaise;/// Whether another cycle leaves the bills until now as they are.
 bool get keepsBills;
/// Create a copy of PaymentSetup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentSetupCopyWith<PaymentSetup> get copyWith => _$PaymentSetupCopyWithImpl<PaymentSetup>(this as PaymentSetup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaymentSetup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentSetup&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.countFrom, _this.countFrom) || other.countFrom == _this.countFrom)&&(identical(other.billFrom, _this.billFrom) || other.billFrom == _this.billFrom)&&(identical(other.charging, _this.charging) || other.charging == _this.charging)&&(identical(other.pricePaise, _this.pricePaise) || other.pricePaise == _this.pricePaise)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.cycleDays, _this.cycleDays) || other.cycleDays == _this.cycleDays)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.paidPaise, _this.paidPaise) || other.paidPaise == _this.paidPaise)&&(identical(other.paidOn, _this.paidOn) || other.paidOn == _this.paidOn)&&(identical(other.useFrom, _this.useFrom) || other.useFrom == _this.useFrom)&&(identical(other.owedPaise, _this.owedPaise) || other.owedPaise == _this.owedPaise)&&(identical(other.keepsBills, _this.keepsBills) || other.keepsBills == _this.keepsBills));
}


@override
int get hashCode {
  final _this = this as PaymentSetup;
  return Object.hash(runtimeType,_this.vendorId,_this.countFrom,_this.billFrom,_this.charging,_this.pricePaise,_this.cycle,_this.cycleDays,_this.paid,_this.paidPaise,_this.paidOn,_this.useFrom,_this.owedPaise,_this.keepsBills);
}

@override
String toString() {
  final _this = this as PaymentSetup;
  return 'PaymentSetup(vendorId: ${_this.vendorId}, countFrom: ${_this.countFrom}, billFrom: ${_this.billFrom}, charging: ${_this.charging}, pricePaise: ${_this.pricePaise}, cycle: ${_this.cycle}, cycleDays: ${_this.cycleDays}, paid: ${_this.paid}, paidPaise: ${_this.paidPaise}, paidOn: ${_this.paidOn}, useFrom: ${_this.useFrom}, owedPaise: ${_this.owedPaise}, keepsBills: ${_this.keepsBills})';
}


}

/// @nodoc
abstract mixin class $PaymentSetupCopyWith<$Res>  {
  factory $PaymentSetupCopyWith(PaymentSetup value, $Res Function(PaymentSetup) _then) = _$PaymentSetupCopyWithImpl;
@useResult
$Res call({
 String vendorId, DateTime countFrom, DateTime billFrom, Charging charging, int? pricePaise, BillCycle cycle, int cycleDays, PaidAnswer? paid, int? paidPaise, DateTime? paidOn, DateTime? useFrom, int? owedPaise, bool keepsBills
});




}
/// @nodoc
class _$PaymentSetupCopyWithImpl<$Res>
    implements $PaymentSetupCopyWith<$Res> {
  _$PaymentSetupCopyWithImpl(this._self, this._then);

  final PaymentSetup _self;
  final $Res Function(PaymentSetup) _then;

/// Create a copy of PaymentSetup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vendorId = null,Object? countFrom = null,Object? billFrom = null,Object? charging = null,Object? pricePaise = freezed,Object? cycle = null,Object? cycleDays = null,Object? paid = freezed,Object? paidPaise = freezed,Object? paidOn = freezed,Object? useFrom = freezed,Object? owedPaise = freezed,Object? keepsBills = null,}) {
  return _then(PaymentSetup(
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
as DateTime?,owedPaise: freezed == owedPaise ? _self.owedPaise : owedPaise // ignore: cast_nullable_to_non_nullable
as int?,keepsBills: null == keepsBills ? _self.keepsBills : keepsBills // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentSetup].
extension PaymentSetupPatterns on PaymentSetup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentSetup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentSetup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentSetup value)  $default,){
final _that = this;
switch (_that) {
case _PaymentSetup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentSetup value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentSetup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  Charging charging,  int? pricePaise,  BillCycle cycle,  int cycleDays,  PaidAnswer? paid,  int? paidPaise,  DateTime? paidOn,  DateTime? useFrom,  int? owedPaise,  bool keepsBills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentSetup() when $default != null:
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.charging,_that.pricePaise,_that.cycle,_that.cycleDays,_that.paid,_that.paidPaise,_that.paidOn,_that.useFrom,_that.owedPaise,_that.keepsBills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  Charging charging,  int? pricePaise,  BillCycle cycle,  int cycleDays,  PaidAnswer? paid,  int? paidPaise,  DateTime? paidOn,  DateTime? useFrom,  int? owedPaise,  bool keepsBills)  $default,) {final _that = this;
switch (_that) {
case _PaymentSetup():
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.charging,_that.pricePaise,_that.cycle,_that.cycleDays,_that.paid,_that.paidPaise,_that.paidOn,_that.useFrom,_that.owedPaise,_that.keepsBills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  Charging charging,  int? pricePaise,  BillCycle cycle,  int cycleDays,  PaidAnswer? paid,  int? paidPaise,  DateTime? paidOn,  DateTime? useFrom,  int? owedPaise,  bool keepsBills)?  $default,) {final _that = this;
switch (_that) {
case _PaymentSetup() when $default != null:
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.charging,_that.pricePaise,_that.cycle,_that.cycleDays,_that.paid,_that.paidPaise,_that.paidOn,_that.useFrom,_that.owedPaise,_that.keepsBills);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentSetup extends PaymentSetup {
  const _PaymentSetup({required this.vendorId, required this.countFrom, required this.billFrom, this.charging = Charging.perPlate, this.pricePaise, this.cycle = BillCycle.monthly, this.cycleDays = PaymentTerms.usualCycleDays, this.paid, this.paidPaise, this.paidOn, this.useFrom, this.owedPaise, this.keepsBills = true}): super._();
  

@override final  String vendorId;
/// Meals before it do not count.
@override final  DateTime countFrom;
/// Any day on which a bill starts.
@override final  DateTime billFrom;
@override@JsonKey() final  Charging charging;
/// Of a plate or of each bill, depending on [charging].
@override final  int? pricePaise;
@override@JsonKey() final  BillCycle cycle;
@override@JsonKey() final  int cycleDays;
@override final  PaidAnswer? paid;
@override final  int? paidPaise;
@override final  DateTime? paidOn;
@override final  DateTime? useFrom;
@override final  int? owedPaise;
/// Whether another cycle leaves the bills until now as they are.
@override@JsonKey() final  bool keepsBills;

/// Create a copy of PaymentSetup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentSetupCopyWith<_PaymentSetup> get copyWith => __$PaymentSetupCopyWithImpl<_PaymentSetup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentSetup&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.countFrom, countFrom) || other.countFrom == countFrom)&&(identical(other.billFrom, billFrom) || other.billFrom == billFrom)&&(identical(other.charging, charging) || other.charging == charging)&&(identical(other.pricePaise, pricePaise) || other.pricePaise == pricePaise)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.cycleDays, cycleDays) || other.cycleDays == cycleDays)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paidPaise, paidPaise) || other.paidPaise == paidPaise)&&(identical(other.paidOn, paidOn) || other.paidOn == paidOn)&&(identical(other.useFrom, useFrom) || other.useFrom == useFrom)&&(identical(other.owedPaise, owedPaise) || other.owedPaise == owedPaise)&&(identical(other.keepsBills, keepsBills) || other.keepsBills == keepsBills));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vendorId,countFrom,billFrom,charging,pricePaise,cycle,cycleDays,paid,paidPaise,paidOn,useFrom,owedPaise,keepsBills);
}

@override
String toString() {
    return 'PaymentSetup(vendorId: $vendorId, countFrom: $countFrom, billFrom: $billFrom, charging: $charging, pricePaise: $pricePaise, cycle: $cycle, cycleDays: $cycleDays, paid: $paid, paidPaise: $paidPaise, paidOn: $paidOn, useFrom: $useFrom, owedPaise: $owedPaise, keepsBills: $keepsBills)';
}


}

/// @nodoc
abstract mixin class _$PaymentSetupCopyWith<$Res> implements $PaymentSetupCopyWith<$Res> {
  factory _$PaymentSetupCopyWith(_PaymentSetup value, $Res Function(_PaymentSetup) _then) = __$PaymentSetupCopyWithImpl;
@override @useResult
$Res call({
 String vendorId, DateTime countFrom, DateTime billFrom, Charging charging, int? pricePaise, BillCycle cycle, int cycleDays, PaidAnswer? paid, int? paidPaise, DateTime? paidOn, DateTime? useFrom, int? owedPaise, bool keepsBills
});




}
/// @nodoc
class __$PaymentSetupCopyWithImpl<$Res>
    implements _$PaymentSetupCopyWith<$Res> {
  __$PaymentSetupCopyWithImpl(this._self, this._then);

  final _PaymentSetup _self;
  final $Res Function(_PaymentSetup) _then;

/// Create a copy of PaymentSetup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vendorId = null,Object? countFrom = null,Object? billFrom = null,Object? charging = null,Object? pricePaise = freezed,Object? cycle = null,Object? cycleDays = null,Object? paid = freezed,Object? paidPaise = freezed,Object? paidOn = freezed,Object? useFrom = freezed,Object? owedPaise = freezed,Object? keepsBills = null,}) {
  return _then(_PaymentSetup(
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
as DateTime?,owedPaise: freezed == owedPaise ? _self.owedPaise : owedPaise // ignore: cast_nullable_to_non_nullable
as int?,keepsBills: null == keepsBills ? _self.keepsBills : keepsBills // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

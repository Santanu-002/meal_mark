// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_terms.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentTerms {

 String get vendorId;/// Meals before it do not count.
 DateTime get countFrom;/// Any day on which a bill starts.
 DateTime get billFrom;/// Bills that start before it are charged already, or not at all.
 DateTime get fixedFrom; Charging get charging;/// The amount of each bill, for [Charging.fixed].
 int? get fixedPaise; bool get paysInAdvance; BillCycle get cycle; int get cycleDays;/// How often bills came before, oldest first. Each has an end.
 List<BillPlan> get pastPlans;
/// Create a copy of PaymentTerms
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentTermsCopyWith<PaymentTerms> get copyWith => _$PaymentTermsCopyWithImpl<PaymentTerms>(this as PaymentTerms, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaymentTerms;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentTerms&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.countFrom, _this.countFrom) || other.countFrom == _this.countFrom)&&(identical(other.billFrom, _this.billFrom) || other.billFrom == _this.billFrom)&&(identical(other.fixedFrom, _this.fixedFrom) || other.fixedFrom == _this.fixedFrom)&&(identical(other.charging, _this.charging) || other.charging == _this.charging)&&(identical(other.fixedPaise, _this.fixedPaise) || other.fixedPaise == _this.fixedPaise)&&(identical(other.paysInAdvance, _this.paysInAdvance) || other.paysInAdvance == _this.paysInAdvance)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.cycleDays, _this.cycleDays) || other.cycleDays == _this.cycleDays)&&const DeepCollectionEquality().equals(other.pastPlans, _this.pastPlans));
}


@override
int get hashCode {
  final _this = this as PaymentTerms;
  return Object.hash(runtimeType,_this.vendorId,_this.countFrom,_this.billFrom,_this.fixedFrom,_this.charging,_this.fixedPaise,_this.paysInAdvance,_this.cycle,_this.cycleDays,const DeepCollectionEquality().hash(_this.pastPlans));
}

@override
String toString() {
  final _this = this as PaymentTerms;
  return 'PaymentTerms(vendorId: ${_this.vendorId}, countFrom: ${_this.countFrom}, billFrom: ${_this.billFrom}, fixedFrom: ${_this.fixedFrom}, charging: ${_this.charging}, fixedPaise: ${_this.fixedPaise}, paysInAdvance: ${_this.paysInAdvance}, cycle: ${_this.cycle}, cycleDays: ${_this.cycleDays}, pastPlans: ${_this.pastPlans})';
}


}

/// @nodoc
abstract mixin class $PaymentTermsCopyWith<$Res>  {
  factory $PaymentTermsCopyWith(PaymentTerms value, $Res Function(PaymentTerms) _then) = _$PaymentTermsCopyWithImpl;
@useResult
$Res call({
 String vendorId, DateTime countFrom, DateTime billFrom, DateTime fixedFrom, Charging charging, int? fixedPaise, bool paysInAdvance, BillCycle cycle, int cycleDays, List<BillPlan> pastPlans
});




}
/// @nodoc
class _$PaymentTermsCopyWithImpl<$Res>
    implements $PaymentTermsCopyWith<$Res> {
  _$PaymentTermsCopyWithImpl(this._self, this._then);

  final PaymentTerms _self;
  final $Res Function(PaymentTerms) _then;

/// Create a copy of PaymentTerms
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vendorId = null,Object? countFrom = null,Object? billFrom = null,Object? fixedFrom = null,Object? charging = null,Object? fixedPaise = freezed,Object? paysInAdvance = null,Object? cycle = null,Object? cycleDays = null,Object? pastPlans = null,}) {
  return _then(PaymentTerms(
vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,countFrom: null == countFrom ? _self.countFrom : countFrom // ignore: cast_nullable_to_non_nullable
as DateTime,billFrom: null == billFrom ? _self.billFrom : billFrom // ignore: cast_nullable_to_non_nullable
as DateTime,fixedFrom: null == fixedFrom ? _self.fixedFrom : fixedFrom // ignore: cast_nullable_to_non_nullable
as DateTime,charging: null == charging ? _self.charging : charging // ignore: cast_nullable_to_non_nullable
as Charging,fixedPaise: freezed == fixedPaise ? _self.fixedPaise : fixedPaise // ignore: cast_nullable_to_non_nullable
as int?,paysInAdvance: null == paysInAdvance ? _self.paysInAdvance : paysInAdvance // ignore: cast_nullable_to_non_nullable
as bool,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillCycle,cycleDays: null == cycleDays ? _self.cycleDays : cycleDays // ignore: cast_nullable_to_non_nullable
as int,pastPlans: null == pastPlans ? _self.pastPlans : pastPlans // ignore: cast_nullable_to_non_nullable
as List<BillPlan>,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentTerms].
extension PaymentTermsPatterns on PaymentTerms {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentTerms value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentTerms() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentTerms value)  $default,){
final _that = this;
switch (_that) {
case _PaymentTerms():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentTerms value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentTerms() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  DateTime fixedFrom,  Charging charging,  int? fixedPaise,  bool paysInAdvance,  BillCycle cycle,  int cycleDays,  List<BillPlan> pastPlans)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentTerms() when $default != null:
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.fixedFrom,_that.charging,_that.fixedPaise,_that.paysInAdvance,_that.cycle,_that.cycleDays,_that.pastPlans);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  DateTime fixedFrom,  Charging charging,  int? fixedPaise,  bool paysInAdvance,  BillCycle cycle,  int cycleDays,  List<BillPlan> pastPlans)  $default,) {final _that = this;
switch (_that) {
case _PaymentTerms():
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.fixedFrom,_that.charging,_that.fixedPaise,_that.paysInAdvance,_that.cycle,_that.cycleDays,_that.pastPlans);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String vendorId,  DateTime countFrom,  DateTime billFrom,  DateTime fixedFrom,  Charging charging,  int? fixedPaise,  bool paysInAdvance,  BillCycle cycle,  int cycleDays,  List<BillPlan> pastPlans)?  $default,) {final _that = this;
switch (_that) {
case _PaymentTerms() when $default != null:
return $default(_that.vendorId,_that.countFrom,_that.billFrom,_that.fixedFrom,_that.charging,_that.fixedPaise,_that.paysInAdvance,_that.cycle,_that.cycleDays,_that.pastPlans);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentTerms extends PaymentTerms {
  const _PaymentTerms({required this.vendorId, required this.countFrom, required this.billFrom, required this.fixedFrom, this.charging = Charging.perPlate, this.fixedPaise, this.paysInAdvance = false, this.cycle = BillCycle.monthly, this.cycleDays = PaymentTerms.usualCycleDays,  List<BillPlan> pastPlans = const []}): _pastPlans = pastPlans,super._();
  

@override final  String vendorId;
/// Meals before it do not count.
@override final  DateTime countFrom;
/// Any day on which a bill starts.
@override final  DateTime billFrom;
/// Bills that start before it are charged already, or not at all.
@override final  DateTime fixedFrom;
@override@JsonKey() final  Charging charging;
/// The amount of each bill, for [Charging.fixed].
@override final  int? fixedPaise;
@override@JsonKey() final  bool paysInAdvance;
@override@JsonKey() final  BillCycle cycle;
@override@JsonKey() final  int cycleDays;
/// How often bills came before, oldest first. Each has an end.
 final  List<BillPlan> _pastPlans;
/// How often bills came before, oldest first. Each has an end.
@override@JsonKey() List<BillPlan> get pastPlans {
  if (_pastPlans is EqualUnmodifiableListView) return _pastPlans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pastPlans);
}


/// Create a copy of PaymentTerms
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentTermsCopyWith<_PaymentTerms> get copyWith => __$PaymentTermsCopyWithImpl<_PaymentTerms>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentTerms&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.countFrom, countFrom) || other.countFrom == countFrom)&&(identical(other.billFrom, billFrom) || other.billFrom == billFrom)&&(identical(other.fixedFrom, fixedFrom) || other.fixedFrom == fixedFrom)&&(identical(other.charging, charging) || other.charging == charging)&&(identical(other.fixedPaise, fixedPaise) || other.fixedPaise == fixedPaise)&&(identical(other.paysInAdvance, paysInAdvance) || other.paysInAdvance == paysInAdvance)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.cycleDays, cycleDays) || other.cycleDays == cycleDays)&&const DeepCollectionEquality().equals(other.pastPlans, _pastPlans));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vendorId,countFrom,billFrom,fixedFrom,charging,fixedPaise,paysInAdvance,cycle,cycleDays,const DeepCollectionEquality().hash(_pastPlans));
}

@override
String toString() {
    return 'PaymentTerms(vendorId: $vendorId, countFrom: $countFrom, billFrom: $billFrom, fixedFrom: $fixedFrom, charging: $charging, fixedPaise: $fixedPaise, paysInAdvance: $paysInAdvance, cycle: $cycle, cycleDays: $cycleDays, pastPlans: $pastPlans)';
}


}

/// @nodoc
abstract mixin class _$PaymentTermsCopyWith<$Res> implements $PaymentTermsCopyWith<$Res> {
  factory _$PaymentTermsCopyWith(_PaymentTerms value, $Res Function(_PaymentTerms) _then) = __$PaymentTermsCopyWithImpl;
@override @useResult
$Res call({
 String vendorId, DateTime countFrom, DateTime billFrom, DateTime fixedFrom, Charging charging, int? fixedPaise, bool paysInAdvance, BillCycle cycle, int cycleDays, List<BillPlan> pastPlans
});




}
/// @nodoc
class __$PaymentTermsCopyWithImpl<$Res>
    implements _$PaymentTermsCopyWith<$Res> {
  __$PaymentTermsCopyWithImpl(this._self, this._then);

  final _PaymentTerms _self;
  final $Res Function(_PaymentTerms) _then;

/// Create a copy of PaymentTerms
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vendorId = null,Object? countFrom = null,Object? billFrom = null,Object? fixedFrom = null,Object? charging = null,Object? fixedPaise = freezed,Object? paysInAdvance = null,Object? cycle = null,Object? cycleDays = null,Object? pastPlans = null,}) {
  return _then(_PaymentTerms(
vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,countFrom: null == countFrom ? _self.countFrom : countFrom // ignore: cast_nullable_to_non_nullable
as DateTime,billFrom: null == billFrom ? _self.billFrom : billFrom // ignore: cast_nullable_to_non_nullable
as DateTime,fixedFrom: null == fixedFrom ? _self.fixedFrom : fixedFrom // ignore: cast_nullable_to_non_nullable
as DateTime,charging: null == charging ? _self.charging : charging // ignore: cast_nullable_to_non_nullable
as Charging,fixedPaise: freezed == fixedPaise ? _self.fixedPaise : fixedPaise // ignore: cast_nullable_to_non_nullable
as int?,paysInAdvance: null == paysInAdvance ? _self.paysInAdvance : paysInAdvance // ignore: cast_nullable_to_non_nullable
as bool,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillCycle,cycleDays: null == cycleDays ? _self.cycleDays : cycleDays // ignore: cast_nullable_to_non_nullable
as int,pastPlans: null == pastPlans ? _self._pastPlans : pastPlans // ignore: cast_nullable_to_non_nullable
as List<BillPlan>,
  ));
}


}

// dart format on

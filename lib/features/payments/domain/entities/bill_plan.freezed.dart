// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BillPlan {

 BillCycle get cycle;/// Any day on which a bill starts.
 DateTime get billFrom; int get cycleDays;/// Its last day, if another plan came after it.
 DateTime? get until;
/// Create a copy of BillPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillPlanCopyWith<BillPlan> get copyWith => _$BillPlanCopyWithImpl<BillPlan>(this as BillPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BillPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillPlan&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.billFrom, _this.billFrom) || other.billFrom == _this.billFrom)&&(identical(other.cycleDays, _this.cycleDays) || other.cycleDays == _this.cycleDays)&&(identical(other.until, _this.until) || other.until == _this.until));
}


@override
int get hashCode {
  final _this = this as BillPlan;
  return Object.hash(runtimeType,_this.cycle,_this.billFrom,_this.cycleDays,_this.until);
}

@override
String toString() {
  final _this = this as BillPlan;
  return 'BillPlan(cycle: ${_this.cycle}, billFrom: ${_this.billFrom}, cycleDays: ${_this.cycleDays}, until: ${_this.until})';
}


}

/// @nodoc
abstract mixin class $BillPlanCopyWith<$Res>  {
  factory $BillPlanCopyWith(BillPlan value, $Res Function(BillPlan) _then) = _$BillPlanCopyWithImpl;
@useResult
$Res call({
 BillCycle cycle, DateTime billFrom, int cycleDays, DateTime? until
});




}
/// @nodoc
class _$BillPlanCopyWithImpl<$Res>
    implements $BillPlanCopyWith<$Res> {
  _$BillPlanCopyWithImpl(this._self, this._then);

  final BillPlan _self;
  final $Res Function(BillPlan) _then;

/// Create a copy of BillPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cycle = null,Object? billFrom = null,Object? cycleDays = null,Object? until = freezed,}) {
  return _then(BillPlan(
cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillCycle,billFrom: null == billFrom ? _self.billFrom : billFrom // ignore: cast_nullable_to_non_nullable
as DateTime,cycleDays: null == cycleDays ? _self.cycleDays : cycleDays // ignore: cast_nullable_to_non_nullable
as int,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BillPlan].
extension BillPlanPatterns on BillPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillPlan value)  $default,){
final _that = this;
switch (_that) {
case _BillPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillPlan value)?  $default,){
final _that = this;
switch (_that) {
case _BillPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BillCycle cycle,  DateTime billFrom,  int cycleDays,  DateTime? until)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillPlan() when $default != null:
return $default(_that.cycle,_that.billFrom,_that.cycleDays,_that.until);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BillCycle cycle,  DateTime billFrom,  int cycleDays,  DateTime? until)  $default,) {final _that = this;
switch (_that) {
case _BillPlan():
return $default(_that.cycle,_that.billFrom,_that.cycleDays,_that.until);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BillCycle cycle,  DateTime billFrom,  int cycleDays,  DateTime? until)?  $default,) {final _that = this;
switch (_that) {
case _BillPlan() when $default != null:
return $default(_that.cycle,_that.billFrom,_that.cycleDays,_that.until);case _:
  return null;

}
}

}

/// @nodoc


class _BillPlan extends BillPlan {
  const _BillPlan({required this.cycle, required this.billFrom, required this.cycleDays, this.until}): super._();
  

@override final  BillCycle cycle;
/// Any day on which a bill starts.
@override final  DateTime billFrom;
@override final  int cycleDays;
/// Its last day, if another plan came after it.
@override final  DateTime? until;

/// Create a copy of BillPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillPlanCopyWith<_BillPlan> get copyWith => __$BillPlanCopyWithImpl<_BillPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillPlan&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.billFrom, billFrom) || other.billFrom == billFrom)&&(identical(other.cycleDays, cycleDays) || other.cycleDays == cycleDays)&&(identical(other.until, until) || other.until == until));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cycle,billFrom,cycleDays,until);
}

@override
String toString() {
    return 'BillPlan(cycle: $cycle, billFrom: $billFrom, cycleDays: $cycleDays, until: $until)';
}


}

/// @nodoc
abstract mixin class _$BillPlanCopyWith<$Res> implements $BillPlanCopyWith<$Res> {
  factory _$BillPlanCopyWith(_BillPlan value, $Res Function(_BillPlan) _then) = __$BillPlanCopyWithImpl;
@override @useResult
$Res call({
 BillCycle cycle, DateTime billFrom, int cycleDays, DateTime? until
});




}
/// @nodoc
class __$BillPlanCopyWithImpl<$Res>
    implements _$BillPlanCopyWith<$Res> {
  __$BillPlanCopyWithImpl(this._self, this._then);

  final _BillPlan _self;
  final $Res Function(_BillPlan) _then;

/// Create a copy of BillPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cycle = null,Object? billFrom = null,Object? cycleDays = null,Object? until = freezed,}) {
  return _then(_BillPlan(
cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillCycle,billFrom: null == billFrom ? _self.billFrom : billFrom // ignore: cast_nullable_to_non_nullable
as DateTime,cycleDays: null == cycleDays ? _self.cycleDays : cycleDays // ignore: cast_nullable_to_non_nullable
as int,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on

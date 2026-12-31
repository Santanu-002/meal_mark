// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'terms_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TermsChange {

 PaymentTerms get terms;/// When it applies. Null if it only changes when bills of plates end.
 DateTime? get startsOn;/// The fixed amount of the running bill, if it was not charged yet.
 VendorEntry? get lastBill;/// These replace the prices from [startsOn] on. Null keeps those.
 List<VendorPrice>? get prices;
/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TermsChangeCopyWith<TermsChange> get copyWith => _$TermsChangeCopyWithImpl<TermsChange>(this as TermsChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TermsChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TermsChange&&(identical(other.terms, _this.terms) || other.terms == _this.terms)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.lastBill, _this.lastBill) || other.lastBill == _this.lastBill)&&const DeepCollectionEquality().equals(other.prices, _this.prices));
}


@override
int get hashCode {
  final _this = this as TermsChange;
  return Object.hash(runtimeType,_this.terms,_this.startsOn,_this.lastBill,const DeepCollectionEquality().hash(_this.prices));
}

@override
String toString() {
  final _this = this as TermsChange;
  return 'TermsChange(terms: ${_this.terms}, startsOn: ${_this.startsOn}, lastBill: ${_this.lastBill}, prices: ${_this.prices})';
}


}

/// @nodoc
abstract mixin class $TermsChangeCopyWith<$Res>  {
  factory $TermsChangeCopyWith(TermsChange value, $Res Function(TermsChange) _then) = _$TermsChangeCopyWithImpl;
@useResult
$Res call({
 PaymentTerms terms, DateTime? startsOn, VendorEntry? lastBill, List<VendorPrice>? prices
});


$PaymentTermsCopyWith<$Res> get terms;$VendorEntryCopyWith<$Res>? get lastBill;

}
/// @nodoc
class _$TermsChangeCopyWithImpl<$Res>
    implements $TermsChangeCopyWith<$Res> {
  _$TermsChangeCopyWithImpl(this._self, this._then);

  final TermsChange _self;
  final $Res Function(TermsChange) _then;

/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? terms = null,Object? startsOn = freezed,Object? lastBill = freezed,Object? prices = freezed,}) {
  return _then(TermsChange(
terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as PaymentTerms,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastBill: freezed == lastBill ? _self.lastBill : lastBill // ignore: cast_nullable_to_non_nullable
as VendorEntry?,prices: freezed == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as List<VendorPrice>?,
  ));
}
/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentTermsCopyWith<$Res> get terms {
  
  return $PaymentTermsCopyWith<$Res>(_self.terms, (value) {
    return _then(_self.copyWith(terms: value));
  });
}/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VendorEntryCopyWith<$Res>? get lastBill {
    if (_self.lastBill == null) {
    return null;
  }

  return $VendorEntryCopyWith<$Res>(_self.lastBill!, (value) {
    return _then(_self.copyWith(lastBill: value));
  });
}
}


/// Adds pattern-matching-related methods to [TermsChange].
extension TermsChangePatterns on TermsChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TermsChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TermsChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TermsChange value)  $default,){
final _that = this;
switch (_that) {
case _TermsChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TermsChange value)?  $default,){
final _that = this;
switch (_that) {
case _TermsChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PaymentTerms terms,  DateTime? startsOn,  VendorEntry? lastBill,  List<VendorPrice>? prices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TermsChange() when $default != null:
return $default(_that.terms,_that.startsOn,_that.lastBill,_that.prices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PaymentTerms terms,  DateTime? startsOn,  VendorEntry? lastBill,  List<VendorPrice>? prices)  $default,) {final _that = this;
switch (_that) {
case _TermsChange():
return $default(_that.terms,_that.startsOn,_that.lastBill,_that.prices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PaymentTerms terms,  DateTime? startsOn,  VendorEntry? lastBill,  List<VendorPrice>? prices)?  $default,) {final _that = this;
switch (_that) {
case _TermsChange() when $default != null:
return $default(_that.terms,_that.startsOn,_that.lastBill,_that.prices);case _:
  return null;

}
}

}

/// @nodoc


class _TermsChange implements TermsChange {
  const _TermsChange({required this.terms, this.startsOn, this.lastBill,  List<VendorPrice>? prices}): _prices = prices;
  

@override final  PaymentTerms terms;
/// When it applies. Null if it only changes when bills of plates end.
@override final  DateTime? startsOn;
/// The fixed amount of the running bill, if it was not charged yet.
@override final  VendorEntry? lastBill;
/// These replace the prices from [startsOn] on. Null keeps those.
 final  List<VendorPrice>? _prices;
/// These replace the prices from [startsOn] on. Null keeps those.
@override List<VendorPrice>? get prices {
  final value = _prices;
  if (value == null) return null;
  if (_prices is EqualUnmodifiableListView) return _prices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TermsChangeCopyWith<_TermsChange> get copyWith => __$TermsChangeCopyWithImpl<_TermsChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TermsChange&&(identical(other.terms, terms) || other.terms == terms)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.lastBill, lastBill) || other.lastBill == lastBill)&&const DeepCollectionEquality().equals(other.prices, _prices));
}


@override
int get hashCode {
    return Object.hash(runtimeType,terms,startsOn,lastBill,const DeepCollectionEquality().hash(_prices));
}

@override
String toString() {
    return 'TermsChange(terms: $terms, startsOn: $startsOn, lastBill: $lastBill, prices: $prices)';
}


}

/// @nodoc
abstract mixin class _$TermsChangeCopyWith<$Res> implements $TermsChangeCopyWith<$Res> {
  factory _$TermsChangeCopyWith(_TermsChange value, $Res Function(_TermsChange) _then) = __$TermsChangeCopyWithImpl;
@override @useResult
$Res call({
 PaymentTerms terms, DateTime? startsOn, VendorEntry? lastBill, List<VendorPrice>? prices
});


@override $PaymentTermsCopyWith<$Res> get terms;@override $VendorEntryCopyWith<$Res>? get lastBill;

}
/// @nodoc
class __$TermsChangeCopyWithImpl<$Res>
    implements _$TermsChangeCopyWith<$Res> {
  __$TermsChangeCopyWithImpl(this._self, this._then);

  final _TermsChange _self;
  final $Res Function(_TermsChange) _then;

/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? terms = null,Object? startsOn = freezed,Object? lastBill = freezed,Object? prices = freezed,}) {
  return _then(_TermsChange(
terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as PaymentTerms,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastBill: freezed == lastBill ? _self.lastBill : lastBill // ignore: cast_nullable_to_non_nullable
as VendorEntry?,prices: freezed == prices ? _self._prices : prices // ignore: cast_nullable_to_non_nullable
as List<VendorPrice>?,
  ));
}

/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentTermsCopyWith<$Res> get terms {
  
  return $PaymentTermsCopyWith<$Res>(_self.terms, (value) {
    return _then(_self.copyWith(terms: value));
  });
}/// Create a copy of TermsChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VendorEntryCopyWith<$Res>? get lastBill {
    if (_self.lastBill == null) {
    return null;
  }

  return $VendorEntryCopyWith<$Res>(_self.lastBill!, (value) {
    return _then(_self.copyWith(lastBill: value));
  });
}
}

// dart format on

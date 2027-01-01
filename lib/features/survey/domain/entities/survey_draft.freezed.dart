// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'survey_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SurveyDraft {

 SurveyStep get step;/// Not for an account that has a name already.
 bool get asksName;/// Not for a guest. Never saved, as it depends on whose draft it is.
 bool get asksSync; bool get syncs; bool get isAutomatic; int get autoDelay; bool get notifiesWhenMarked;/// Whether [marking] is for all meals, or only for those not in [markings].
 bool get marksAlike;/// By meal ID.
 Map<String, Marking> get markings; List<Meal> get meals; List<Vendor> get vendors; bool get tracksPayments;/// Of the vendors that are set up.
 List<PaymentSetup> get payments; List<HolidayRule> get rules;
/// Create a copy of SurveyDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SurveyDraftCopyWith<SurveyDraft> get copyWith => _$SurveyDraftCopyWithImpl<SurveyDraft>(this as SurveyDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SurveyDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SurveyDraft&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.asksName, _this.asksName) || other.asksName == _this.asksName)&&(identical(other.asksSync, _this.asksSync) || other.asksSync == _this.asksSync)&&(identical(other.syncs, _this.syncs) || other.syncs == _this.syncs)&&(identical(other.isAutomatic, _this.isAutomatic) || other.isAutomatic == _this.isAutomatic)&&(identical(other.autoDelay, _this.autoDelay) || other.autoDelay == _this.autoDelay)&&(identical(other.notifiesWhenMarked, _this.notifiesWhenMarked) || other.notifiesWhenMarked == _this.notifiesWhenMarked)&&(identical(other.marksAlike, _this.marksAlike) || other.marksAlike == _this.marksAlike)&&const DeepCollectionEquality().equals(other.markings, _this.markings)&&const DeepCollectionEquality().equals(other.meals, _this.meals)&&const DeepCollectionEquality().equals(other.vendors, _this.vendors)&&(identical(other.tracksPayments, _this.tracksPayments) || other.tracksPayments == _this.tracksPayments)&&const DeepCollectionEquality().equals(other.payments, _this.payments)&&const DeepCollectionEquality().equals(other.rules, _this.rules));
}


@override
int get hashCode {
  final _this = this as SurveyDraft;
  return Object.hash(runtimeType,_this.step,_this.asksName,_this.asksSync,_this.syncs,_this.isAutomatic,_this.autoDelay,_this.notifiesWhenMarked,_this.marksAlike,const DeepCollectionEquality().hash(_this.markings),const DeepCollectionEquality().hash(_this.meals),const DeepCollectionEquality().hash(_this.vendors),_this.tracksPayments,const DeepCollectionEquality().hash(_this.payments),const DeepCollectionEquality().hash(_this.rules));
}

@override
String toString() {
  final _this = this as SurveyDraft;
  return 'SurveyDraft(step: ${_this.step}, asksName: ${_this.asksName}, asksSync: ${_this.asksSync}, syncs: ${_this.syncs}, isAutomatic: ${_this.isAutomatic}, autoDelay: ${_this.autoDelay}, notifiesWhenMarked: ${_this.notifiesWhenMarked}, marksAlike: ${_this.marksAlike}, markings: ${_this.markings}, meals: ${_this.meals}, vendors: ${_this.vendors}, tracksPayments: ${_this.tracksPayments}, payments: ${_this.payments}, rules: ${_this.rules})';
}


}

/// @nodoc
abstract mixin class $SurveyDraftCopyWith<$Res>  {
  factory $SurveyDraftCopyWith(SurveyDraft value, $Res Function(SurveyDraft) _then) = _$SurveyDraftCopyWithImpl;
@useResult
$Res call({
 SurveyStep step, bool asksName, bool asksSync, bool syncs, bool isAutomatic, int autoDelay, bool notifiesWhenMarked, bool marksAlike, Map<String, Marking> markings, List<Meal> meals, List<Vendor> vendors, bool tracksPayments, List<PaymentSetup> payments, List<HolidayRule> rules
});




}
/// @nodoc
class _$SurveyDraftCopyWithImpl<$Res>
    implements $SurveyDraftCopyWith<$Res> {
  _$SurveyDraftCopyWithImpl(this._self, this._then);

  final SurveyDraft _self;
  final $Res Function(SurveyDraft) _then;

/// Create a copy of SurveyDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? asksName = null,Object? asksSync = null,Object? syncs = null,Object? isAutomatic = null,Object? autoDelay = null,Object? notifiesWhenMarked = null,Object? marksAlike = null,Object? markings = null,Object? meals = null,Object? vendors = null,Object? tracksPayments = null,Object? payments = null,Object? rules = null,}) {
  return _then(SurveyDraft(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,asksName: null == asksName ? _self.asksName : asksName // ignore: cast_nullable_to_non_nullable
as bool,asksSync: null == asksSync ? _self.asksSync : asksSync // ignore: cast_nullable_to_non_nullable
as bool,syncs: null == syncs ? _self.syncs : syncs // ignore: cast_nullable_to_non_nullable
as bool,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifiesWhenMarked: null == notifiesWhenMarked ? _self.notifiesWhenMarked : notifiesWhenMarked // ignore: cast_nullable_to_non_nullable
as bool,marksAlike: null == marksAlike ? _self.marksAlike : marksAlike // ignore: cast_nullable_to_non_nullable
as bool,markings: null == markings ? _self.markings : markings // ignore: cast_nullable_to_non_nullable
as Map<String, Marking>,meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<Meal>,vendors: null == vendors ? _self.vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<Vendor>,tracksPayments: null == tracksPayments ? _self.tracksPayments : tracksPayments // ignore: cast_nullable_to_non_nullable
as bool,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentSetup>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<HolidayRule>,
  ));
}

}


/// Adds pattern-matching-related methods to [SurveyDraft].
extension SurveyDraftPatterns on SurveyDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SurveyDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SurveyDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SurveyDraft value)  $default,){
final _that = this;
switch (_that) {
case _SurveyDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SurveyDraft value)?  $default,){
final _that = this;
switch (_that) {
case _SurveyDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SurveyStep step,  bool asksName,  bool asksSync,  bool syncs,  bool isAutomatic,  int autoDelay,  bool notifiesWhenMarked,  bool marksAlike,  Map<String, Marking> markings,  List<Meal> meals,  List<Vendor> vendors,  bool tracksPayments,  List<PaymentSetup> payments,  List<HolidayRule> rules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SurveyDraft() when $default != null:
return $default(_that.step,_that.asksName,_that.asksSync,_that.syncs,_that.isAutomatic,_that.autoDelay,_that.notifiesWhenMarked,_that.marksAlike,_that.markings,_that.meals,_that.vendors,_that.tracksPayments,_that.payments,_that.rules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SurveyStep step,  bool asksName,  bool asksSync,  bool syncs,  bool isAutomatic,  int autoDelay,  bool notifiesWhenMarked,  bool marksAlike,  Map<String, Marking> markings,  List<Meal> meals,  List<Vendor> vendors,  bool tracksPayments,  List<PaymentSetup> payments,  List<HolidayRule> rules)  $default,) {final _that = this;
switch (_that) {
case _SurveyDraft():
return $default(_that.step,_that.asksName,_that.asksSync,_that.syncs,_that.isAutomatic,_that.autoDelay,_that.notifiesWhenMarked,_that.marksAlike,_that.markings,_that.meals,_that.vendors,_that.tracksPayments,_that.payments,_that.rules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SurveyStep step,  bool asksName,  bool asksSync,  bool syncs,  bool isAutomatic,  int autoDelay,  bool notifiesWhenMarked,  bool marksAlike,  Map<String, Marking> markings,  List<Meal> meals,  List<Vendor> vendors,  bool tracksPayments,  List<PaymentSetup> payments,  List<HolidayRule> rules)?  $default,) {final _that = this;
switch (_that) {
case _SurveyDraft() when $default != null:
return $default(_that.step,_that.asksName,_that.asksSync,_that.syncs,_that.isAutomatic,_that.autoDelay,_that.notifiesWhenMarked,_that.marksAlike,_that.markings,_that.meals,_that.vendors,_that.tracksPayments,_that.payments,_that.rules);case _:
  return null;

}
}

}

/// @nodoc


class _SurveyDraft extends SurveyDraft {
  const _SurveyDraft({this.step = SurveyStep.meals, this.asksName = false, this.asksSync = false, this.syncs = true, this.isAutomatic = true, this.autoDelay = Meal.usualAutoDelay, this.notifiesWhenMarked = false, this.marksAlike = true,  Map<String, Marking> markings = const {},  List<Meal> meals = const [],  List<Vendor> vendors = const [], this.tracksPayments = true,  List<PaymentSetup> payments = const [],  List<HolidayRule> rules = const []}): _markings = markings,_meals = meals,_vendors = vendors,_payments = payments,_rules = rules,super._();
  

@override@JsonKey() final  SurveyStep step;
/// Not for an account that has a name already.
@override@JsonKey() final  bool asksName;
/// Not for a guest. Never saved, as it depends on whose draft it is.
@override@JsonKey() final  bool asksSync;
@override@JsonKey() final  bool syncs;
@override@JsonKey() final  bool isAutomatic;
@override@JsonKey() final  int autoDelay;
@override@JsonKey() final  bool notifiesWhenMarked;
/// Whether [marking] is for all meals, or only for those not in [markings].
@override@JsonKey() final  bool marksAlike;
/// By meal ID.
 final  Map<String, Marking> _markings;
/// By meal ID.
@override@JsonKey() Map<String, Marking> get markings {
  if (_markings is EqualUnmodifiableMapView) return _markings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_markings);
}

 final  List<Meal> _meals;
@override@JsonKey() List<Meal> get meals {
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meals);
}

 final  List<Vendor> _vendors;
@override@JsonKey() List<Vendor> get vendors {
  if (_vendors is EqualUnmodifiableListView) return _vendors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vendors);
}

@override@JsonKey() final  bool tracksPayments;
/// Of the vendors that are set up.
 final  List<PaymentSetup> _payments;
/// Of the vendors that are set up.
@override@JsonKey() List<PaymentSetup> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}

 final  List<HolidayRule> _rules;
@override@JsonKey() List<HolidayRule> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}


/// Create a copy of SurveyDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SurveyDraftCopyWith<_SurveyDraft> get copyWith => __$SurveyDraftCopyWithImpl<_SurveyDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SurveyDraft&&(identical(other.step, step) || other.step == step)&&(identical(other.asksName, asksName) || other.asksName == asksName)&&(identical(other.asksSync, asksSync) || other.asksSync == asksSync)&&(identical(other.syncs, syncs) || other.syncs == syncs)&&(identical(other.isAutomatic, isAutomatic) || other.isAutomatic == isAutomatic)&&(identical(other.autoDelay, autoDelay) || other.autoDelay == autoDelay)&&(identical(other.notifiesWhenMarked, notifiesWhenMarked) || other.notifiesWhenMarked == notifiesWhenMarked)&&(identical(other.marksAlike, marksAlike) || other.marksAlike == marksAlike)&&const DeepCollectionEquality().equals(other.markings, _markings)&&const DeepCollectionEquality().equals(other.meals, _meals)&&const DeepCollectionEquality().equals(other.vendors, _vendors)&&(identical(other.tracksPayments, tracksPayments) || other.tracksPayments == tracksPayments)&&const DeepCollectionEquality().equals(other.payments, _payments)&&const DeepCollectionEquality().equals(other.rules, _rules));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,asksName,asksSync,syncs,isAutomatic,autoDelay,notifiesWhenMarked,marksAlike,const DeepCollectionEquality().hash(_markings),const DeepCollectionEquality().hash(_meals),const DeepCollectionEquality().hash(_vendors),tracksPayments,const DeepCollectionEquality().hash(_payments),const DeepCollectionEquality().hash(_rules));
}

@override
String toString() {
    return 'SurveyDraft(step: $step, asksName: $asksName, asksSync: $asksSync, syncs: $syncs, isAutomatic: $isAutomatic, autoDelay: $autoDelay, notifiesWhenMarked: $notifiesWhenMarked, marksAlike: $marksAlike, markings: $markings, meals: $meals, vendors: $vendors, tracksPayments: $tracksPayments, payments: $payments, rules: $rules)';
}


}

/// @nodoc
abstract mixin class _$SurveyDraftCopyWith<$Res> implements $SurveyDraftCopyWith<$Res> {
  factory _$SurveyDraftCopyWith(_SurveyDraft value, $Res Function(_SurveyDraft) _then) = __$SurveyDraftCopyWithImpl;
@override @useResult
$Res call({
 SurveyStep step, bool asksName, bool asksSync, bool syncs, bool isAutomatic, int autoDelay, bool notifiesWhenMarked, bool marksAlike, Map<String, Marking> markings, List<Meal> meals, List<Vendor> vendors, bool tracksPayments, List<PaymentSetup> payments, List<HolidayRule> rules
});




}
/// @nodoc
class __$SurveyDraftCopyWithImpl<$Res>
    implements _$SurveyDraftCopyWith<$Res> {
  __$SurveyDraftCopyWithImpl(this._self, this._then);

  final _SurveyDraft _self;
  final $Res Function(_SurveyDraft) _then;

/// Create a copy of SurveyDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? asksName = null,Object? asksSync = null,Object? syncs = null,Object? isAutomatic = null,Object? autoDelay = null,Object? notifiesWhenMarked = null,Object? marksAlike = null,Object? markings = null,Object? meals = null,Object? vendors = null,Object? tracksPayments = null,Object? payments = null,Object? rules = null,}) {
  return _then(_SurveyDraft(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,asksName: null == asksName ? _self.asksName : asksName // ignore: cast_nullable_to_non_nullable
as bool,asksSync: null == asksSync ? _self.asksSync : asksSync // ignore: cast_nullable_to_non_nullable
as bool,syncs: null == syncs ? _self.syncs : syncs // ignore: cast_nullable_to_non_nullable
as bool,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifiesWhenMarked: null == notifiesWhenMarked ? _self.notifiesWhenMarked : notifiesWhenMarked // ignore: cast_nullable_to_non_nullable
as bool,marksAlike: null == marksAlike ? _self.marksAlike : marksAlike // ignore: cast_nullable_to_non_nullable
as bool,markings: null == markings ? _self._markings : markings // ignore: cast_nullable_to_non_nullable
as Map<String, Marking>,meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<Meal>,vendors: null == vendors ? _self._vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<Vendor>,tracksPayments: null == tracksPayments ? _self.tracksPayments : tracksPayments // ignore: cast_nullable_to_non_nullable
as bool,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentSetup>,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<HolidayRule>,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'survey_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SurveyDraftModel {

@JsonKey(unknownEnumValue: SurveyStep.marking) SurveyStep get step; List<MealModel> get meals; List<VendorModel> get vendors; bool get asksName; bool get syncs; bool get isAutomatic; int get autoDelay; bool get notifiesWhenMarked; bool get marksAlike; Map<String, MarkingModel> get markings; List<HolidayRuleModel> get rules; bool? get tracksPayments; List<PaymentSetupModel> get payments;
/// Create a copy of SurveyDraftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SurveyDraftModelCopyWith<SurveyDraftModel> get copyWith => _$SurveyDraftModelCopyWithImpl<SurveyDraftModel>(this as SurveyDraftModel, _$identity);

  /// Serializes this SurveyDraftModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SurveyDraftModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SurveyDraftModel&&(identical(other.step, _this.step) || other.step == _this.step)&&const DeepCollectionEquality().equals(other.meals, _this.meals)&&const DeepCollectionEquality().equals(other.vendors, _this.vendors)&&(identical(other.asksName, _this.asksName) || other.asksName == _this.asksName)&&(identical(other.syncs, _this.syncs) || other.syncs == _this.syncs)&&(identical(other.isAutomatic, _this.isAutomatic) || other.isAutomatic == _this.isAutomatic)&&(identical(other.autoDelay, _this.autoDelay) || other.autoDelay == _this.autoDelay)&&(identical(other.notifiesWhenMarked, _this.notifiesWhenMarked) || other.notifiesWhenMarked == _this.notifiesWhenMarked)&&(identical(other.marksAlike, _this.marksAlike) || other.marksAlike == _this.marksAlike)&&const DeepCollectionEquality().equals(other.markings, _this.markings)&&const DeepCollectionEquality().equals(other.rules, _this.rules)&&(identical(other.tracksPayments, _this.tracksPayments) || other.tracksPayments == _this.tracksPayments)&&const DeepCollectionEquality().equals(other.payments, _this.payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SurveyDraftModel;
  return Object.hash(runtimeType,_this.step,const DeepCollectionEquality().hash(_this.meals),const DeepCollectionEquality().hash(_this.vendors),_this.asksName,_this.syncs,_this.isAutomatic,_this.autoDelay,_this.notifiesWhenMarked,_this.marksAlike,const DeepCollectionEquality().hash(_this.markings),const DeepCollectionEquality().hash(_this.rules),_this.tracksPayments,const DeepCollectionEquality().hash(_this.payments));
}

@override
String toString() {
  final _this = this as SurveyDraftModel;
  return 'SurveyDraftModel(step: ${_this.step}, meals: ${_this.meals}, vendors: ${_this.vendors}, asksName: ${_this.asksName}, syncs: ${_this.syncs}, isAutomatic: ${_this.isAutomatic}, autoDelay: ${_this.autoDelay}, notifiesWhenMarked: ${_this.notifiesWhenMarked}, marksAlike: ${_this.marksAlike}, markings: ${_this.markings}, rules: ${_this.rules}, tracksPayments: ${_this.tracksPayments}, payments: ${_this.payments})';
}


}

/// @nodoc
abstract mixin class $SurveyDraftModelCopyWith<$Res>  {
  factory $SurveyDraftModelCopyWith(SurveyDraftModel value, $Res Function(SurveyDraftModel) _then) = _$SurveyDraftModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: SurveyStep.marking) SurveyStep step, List<MealModel> meals, List<VendorModel> vendors, bool asksName, bool syncs, bool isAutomatic, int autoDelay, bool notifiesWhenMarked, bool marksAlike, Map<String, MarkingModel> markings, List<HolidayRuleModel> rules, bool? tracksPayments, List<PaymentSetupModel> payments
});




}
/// @nodoc
class _$SurveyDraftModelCopyWithImpl<$Res>
    implements $SurveyDraftModelCopyWith<$Res> {
  _$SurveyDraftModelCopyWithImpl(this._self, this._then);

  final SurveyDraftModel _self;
  final $Res Function(SurveyDraftModel) _then;

/// Create a copy of SurveyDraftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? meals = null,Object? vendors = null,Object? asksName = null,Object? syncs = null,Object? isAutomatic = null,Object? autoDelay = null,Object? notifiesWhenMarked = null,Object? marksAlike = null,Object? markings = null,Object? rules = null,Object? tracksPayments = freezed,Object? payments = null,}) {
  return _then(SurveyDraftModel(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealModel>,vendors: null == vendors ? _self.vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<VendorModel>,asksName: null == asksName ? _self.asksName : asksName // ignore: cast_nullable_to_non_nullable
as bool,syncs: null == syncs ? _self.syncs : syncs // ignore: cast_nullable_to_non_nullable
as bool,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifiesWhenMarked: null == notifiesWhenMarked ? _self.notifiesWhenMarked : notifiesWhenMarked // ignore: cast_nullable_to_non_nullable
as bool,marksAlike: null == marksAlike ? _self.marksAlike : marksAlike // ignore: cast_nullable_to_non_nullable
as bool,markings: null == markings ? _self.markings : markings // ignore: cast_nullable_to_non_nullable
as Map<String, MarkingModel>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<HolidayRuleModel>,tracksPayments: freezed == tracksPayments ? _self.tracksPayments : tracksPayments // ignore: cast_nullable_to_non_nullable
as bool?,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentSetupModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [SurveyDraftModel].
extension SurveyDraftModelPatterns on SurveyDraftModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SurveyDraftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SurveyDraftModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SurveyDraftModel value)  $default,){
final _that = this;
switch (_that) {
case _SurveyDraftModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SurveyDraftModel value)?  $default,){
final _that = this;
switch (_that) {
case _SurveyDraftModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: SurveyStep.marking)  SurveyStep step,  List<MealModel> meals,  List<VendorModel> vendors,  bool asksName,  bool syncs,  bool isAutomatic,  int autoDelay,  bool notifiesWhenMarked,  bool marksAlike,  Map<String, MarkingModel> markings,  List<HolidayRuleModel> rules,  bool? tracksPayments,  List<PaymentSetupModel> payments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SurveyDraftModel() when $default != null:
return $default(_that.step,_that.meals,_that.vendors,_that.asksName,_that.syncs,_that.isAutomatic,_that.autoDelay,_that.notifiesWhenMarked,_that.marksAlike,_that.markings,_that.rules,_that.tracksPayments,_that.payments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: SurveyStep.marking)  SurveyStep step,  List<MealModel> meals,  List<VendorModel> vendors,  bool asksName,  bool syncs,  bool isAutomatic,  int autoDelay,  bool notifiesWhenMarked,  bool marksAlike,  Map<String, MarkingModel> markings,  List<HolidayRuleModel> rules,  bool? tracksPayments,  List<PaymentSetupModel> payments)  $default,) {final _that = this;
switch (_that) {
case _SurveyDraftModel():
return $default(_that.step,_that.meals,_that.vendors,_that.asksName,_that.syncs,_that.isAutomatic,_that.autoDelay,_that.notifiesWhenMarked,_that.marksAlike,_that.markings,_that.rules,_that.tracksPayments,_that.payments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: SurveyStep.marking)  SurveyStep step,  List<MealModel> meals,  List<VendorModel> vendors,  bool asksName,  bool syncs,  bool isAutomatic,  int autoDelay,  bool notifiesWhenMarked,  bool marksAlike,  Map<String, MarkingModel> markings,  List<HolidayRuleModel> rules,  bool? tracksPayments,  List<PaymentSetupModel> payments)?  $default,) {final _that = this;
switch (_that) {
case _SurveyDraftModel() when $default != null:
return $default(_that.step,_that.meals,_that.vendors,_that.asksName,_that.syncs,_that.isAutomatic,_that.autoDelay,_that.notifiesWhenMarked,_that.marksAlike,_that.markings,_that.rules,_that.tracksPayments,_that.payments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SurveyDraftModel extends SurveyDraftModel {
  const _SurveyDraftModel({@JsonKey(unknownEnumValue: SurveyStep.marking) required this.step, required  List<MealModel> meals, required  List<VendorModel> vendors, this.asksName = false, this.syncs = true, this.isAutomatic = true, this.autoDelay = Meal.usualAutoDelay, this.notifiesWhenMarked = false, this.marksAlike = true,  Map<String, MarkingModel> markings = const {},  List<HolidayRuleModel> rules = const [], this.tracksPayments,  List<PaymentSetupModel> payments = const []}): _meals = meals,_vendors = vendors,_markings = markings,_rules = rules,_payments = payments,super._();
  factory _SurveyDraftModel.fromJson(Map<String, dynamic> json) => _$SurveyDraftModelFromJson(json);

@override@JsonKey(unknownEnumValue: SurveyStep.marking) final  SurveyStep step;
 final  List<MealModel> _meals;
@override List<MealModel> get meals {
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meals);
}

 final  List<VendorModel> _vendors;
@override List<VendorModel> get vendors {
  if (_vendors is EqualUnmodifiableListView) return _vendors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vendors);
}

@override@JsonKey() final  bool asksName;
@override@JsonKey() final  bool syncs;
@override@JsonKey() final  bool isAutomatic;
@override@JsonKey() final  int autoDelay;
@override@JsonKey() final  bool notifiesWhenMarked;
@override@JsonKey() final  bool marksAlike;
 final  Map<String, MarkingModel> _markings;
@override@JsonKey() Map<String, MarkingModel> get markings {
  if (_markings is EqualUnmodifiableMapView) return _markings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_markings);
}

 final  List<HolidayRuleModel> _rules;
@override@JsonKey() List<HolidayRuleModel> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

@override final  bool? tracksPayments;
 final  List<PaymentSetupModel> _payments;
@override@JsonKey() List<PaymentSetupModel> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}


/// Create a copy of SurveyDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SurveyDraftModelCopyWith<_SurveyDraftModel> get copyWith => __$SurveyDraftModelCopyWithImpl<_SurveyDraftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SurveyDraftModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SurveyDraftModel&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.meals, _meals)&&const DeepCollectionEquality().equals(other.vendors, _vendors)&&(identical(other.asksName, asksName) || other.asksName == asksName)&&(identical(other.syncs, syncs) || other.syncs == syncs)&&(identical(other.isAutomatic, isAutomatic) || other.isAutomatic == isAutomatic)&&(identical(other.autoDelay, autoDelay) || other.autoDelay == autoDelay)&&(identical(other.notifiesWhenMarked, notifiesWhenMarked) || other.notifiesWhenMarked == notifiesWhenMarked)&&(identical(other.marksAlike, marksAlike) || other.marksAlike == marksAlike)&&const DeepCollectionEquality().equals(other.markings, _markings)&&const DeepCollectionEquality().equals(other.rules, _rules)&&(identical(other.tracksPayments, tracksPayments) || other.tracksPayments == tracksPayments)&&const DeepCollectionEquality().equals(other.payments, _payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,step,const DeepCollectionEquality().hash(_meals),const DeepCollectionEquality().hash(_vendors),asksName,syncs,isAutomatic,autoDelay,notifiesWhenMarked,marksAlike,const DeepCollectionEquality().hash(_markings),const DeepCollectionEquality().hash(_rules),tracksPayments,const DeepCollectionEquality().hash(_payments));
}

@override
String toString() {
    return 'SurveyDraftModel(step: $step, meals: $meals, vendors: $vendors, asksName: $asksName, syncs: $syncs, isAutomatic: $isAutomatic, autoDelay: $autoDelay, notifiesWhenMarked: $notifiesWhenMarked, marksAlike: $marksAlike, markings: $markings, rules: $rules, tracksPayments: $tracksPayments, payments: $payments)';
}


}

/// @nodoc
abstract mixin class _$SurveyDraftModelCopyWith<$Res> implements $SurveyDraftModelCopyWith<$Res> {
  factory _$SurveyDraftModelCopyWith(_SurveyDraftModel value, $Res Function(_SurveyDraftModel) _then) = __$SurveyDraftModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: SurveyStep.marking) SurveyStep step, List<MealModel> meals, List<VendorModel> vendors, bool asksName, bool syncs, bool isAutomatic, int autoDelay, bool notifiesWhenMarked, bool marksAlike, Map<String, MarkingModel> markings, List<HolidayRuleModel> rules, bool? tracksPayments, List<PaymentSetupModel> payments
});




}
/// @nodoc
class __$SurveyDraftModelCopyWithImpl<$Res>
    implements _$SurveyDraftModelCopyWith<$Res> {
  __$SurveyDraftModelCopyWithImpl(this._self, this._then);

  final _SurveyDraftModel _self;
  final $Res Function(_SurveyDraftModel) _then;

/// Create a copy of SurveyDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? meals = null,Object? vendors = null,Object? asksName = null,Object? syncs = null,Object? isAutomatic = null,Object? autoDelay = null,Object? notifiesWhenMarked = null,Object? marksAlike = null,Object? markings = null,Object? rules = null,Object? tracksPayments = freezed,Object? payments = null,}) {
  return _then(_SurveyDraftModel(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealModel>,vendors: null == vendors ? _self._vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<VendorModel>,asksName: null == asksName ? _self.asksName : asksName // ignore: cast_nullable_to_non_nullable
as bool,syncs: null == syncs ? _self.syncs : syncs // ignore: cast_nullable_to_non_nullable
as bool,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifiesWhenMarked: null == notifiesWhenMarked ? _self.notifiesWhenMarked : notifiesWhenMarked // ignore: cast_nullable_to_non_nullable
as bool,marksAlike: null == marksAlike ? _self.marksAlike : marksAlike // ignore: cast_nullable_to_non_nullable
as bool,markings: null == markings ? _self._markings : markings // ignore: cast_nullable_to_non_nullable
as Map<String, MarkingModel>,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<HolidayRuleModel>,tracksPayments: freezed == tracksPayments ? _self.tracksPayments : tracksPayments // ignore: cast_nullable_to_non_nullable
as bool?,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentSetupModel>,
  ));
}


}

// dart format on

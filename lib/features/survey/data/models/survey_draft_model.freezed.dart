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

 SurveyStep get step; List<MealModel> get meals; List<VendorModel> get vendors;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SurveyDraftModel&&(identical(other.step, _this.step) || other.step == _this.step)&&const DeepCollectionEquality().equals(other.meals, _this.meals)&&const DeepCollectionEquality().equals(other.vendors, _this.vendors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SurveyDraftModel;
  return Object.hash(runtimeType,_this.step,const DeepCollectionEquality().hash(_this.meals),const DeepCollectionEquality().hash(_this.vendors));
}

@override
String toString() {
  final _this = this as SurveyDraftModel;
  return 'SurveyDraftModel(step: ${_this.step}, meals: ${_this.meals}, vendors: ${_this.vendors})';
}


}

/// @nodoc
abstract mixin class $SurveyDraftModelCopyWith<$Res>  {
  factory $SurveyDraftModelCopyWith(SurveyDraftModel value, $Res Function(SurveyDraftModel) _then) = _$SurveyDraftModelCopyWithImpl;
@useResult
$Res call({
 SurveyStep step, List<MealModel> meals, List<VendorModel> vendors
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
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? meals = null,Object? vendors = null,}) {
  return _then(SurveyDraftModel(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealModel>,vendors: null == vendors ? _self.vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<VendorModel>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SurveyStep step,  List<MealModel> meals,  List<VendorModel> vendors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SurveyDraftModel() when $default != null:
return $default(_that.step,_that.meals,_that.vendors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SurveyStep step,  List<MealModel> meals,  List<VendorModel> vendors)  $default,) {final _that = this;
switch (_that) {
case _SurveyDraftModel():
return $default(_that.step,_that.meals,_that.vendors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SurveyStep step,  List<MealModel> meals,  List<VendorModel> vendors)?  $default,) {final _that = this;
switch (_that) {
case _SurveyDraftModel() when $default != null:
return $default(_that.step,_that.meals,_that.vendors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SurveyDraftModel extends SurveyDraftModel {
  const _SurveyDraftModel({required this.step, required  List<MealModel> meals, required  List<VendorModel> vendors}): _meals = meals,_vendors = vendors,super._();
  factory _SurveyDraftModel.fromJson(Map<String, dynamic> json) => _$SurveyDraftModelFromJson(json);

@override final  SurveyStep step;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SurveyDraftModel&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.meals, _meals)&&const DeepCollectionEquality().equals(other.vendors, _vendors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,step,const DeepCollectionEquality().hash(_meals),const DeepCollectionEquality().hash(_vendors));
}

@override
String toString() {
    return 'SurveyDraftModel(step: $step, meals: $meals, vendors: $vendors)';
}


}

/// @nodoc
abstract mixin class _$SurveyDraftModelCopyWith<$Res> implements $SurveyDraftModelCopyWith<$Res> {
  factory _$SurveyDraftModelCopyWith(_SurveyDraftModel value, $Res Function(_SurveyDraftModel) _then) = __$SurveyDraftModelCopyWithImpl;
@override @useResult
$Res call({
 SurveyStep step, List<MealModel> meals, List<VendorModel> vendors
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
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? meals = null,Object? vendors = null,}) {
  return _then(_SurveyDraftModel(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealModel>,vendors: null == vendors ? _self._vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<VendorModel>,
  ));
}


}

// dart format on

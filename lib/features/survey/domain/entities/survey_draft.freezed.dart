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

 SurveyStep get step; List<Meal> get meals; List<Vendor> get vendors;
/// Create a copy of SurveyDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SurveyDraftCopyWith<SurveyDraft> get copyWith => _$SurveyDraftCopyWithImpl<SurveyDraft>(this as SurveyDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SurveyDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SurveyDraft&&(identical(other.step, _this.step) || other.step == _this.step)&&const DeepCollectionEquality().equals(other.meals, _this.meals)&&const DeepCollectionEquality().equals(other.vendors, _this.vendors));
}


@override
int get hashCode {
  final _this = this as SurveyDraft;
  return Object.hash(runtimeType,_this.step,const DeepCollectionEquality().hash(_this.meals),const DeepCollectionEquality().hash(_this.vendors));
}

@override
String toString() {
  final _this = this as SurveyDraft;
  return 'SurveyDraft(step: ${_this.step}, meals: ${_this.meals}, vendors: ${_this.vendors})';
}


}

/// @nodoc
abstract mixin class $SurveyDraftCopyWith<$Res>  {
  factory $SurveyDraftCopyWith(SurveyDraft value, $Res Function(SurveyDraft) _then) = _$SurveyDraftCopyWithImpl;
@useResult
$Res call({
 SurveyStep step, List<Meal> meals, List<Vendor> vendors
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
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? meals = null,Object? vendors = null,}) {
  return _then(SurveyDraft(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<Meal>,vendors: null == vendors ? _self.vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<Vendor>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SurveyStep step,  List<Meal> meals,  List<Vendor> vendors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SurveyDraft() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SurveyStep step,  List<Meal> meals,  List<Vendor> vendors)  $default,) {final _that = this;
switch (_that) {
case _SurveyDraft():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SurveyStep step,  List<Meal> meals,  List<Vendor> vendors)?  $default,) {final _that = this;
switch (_that) {
case _SurveyDraft() when $default != null:
return $default(_that.step,_that.meals,_that.vendors);case _:
  return null;

}
}

}

/// @nodoc


class _SurveyDraft implements SurveyDraft {
  const _SurveyDraft({this.step = SurveyStep.meals,  List<Meal> meals = const [],  List<Vendor> vendors = const []}): _meals = meals,_vendors = vendors;
  

@override@JsonKey() final  SurveyStep step;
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


/// Create a copy of SurveyDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SurveyDraftCopyWith<_SurveyDraft> get copyWith => __$SurveyDraftCopyWithImpl<_SurveyDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SurveyDraft&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.meals, _meals)&&const DeepCollectionEquality().equals(other.vendors, _vendors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,const DeepCollectionEquality().hash(_meals),const DeepCollectionEquality().hash(_vendors));
}

@override
String toString() {
    return 'SurveyDraft(step: $step, meals: $meals, vendors: $vendors)';
}


}

/// @nodoc
abstract mixin class _$SurveyDraftCopyWith<$Res> implements $SurveyDraftCopyWith<$Res> {
  factory _$SurveyDraftCopyWith(_SurveyDraft value, $Res Function(_SurveyDraft) _then) = __$SurveyDraftCopyWithImpl;
@override @useResult
$Res call({
 SurveyStep step, List<Meal> meals, List<Vendor> vendors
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
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? meals = null,Object? vendors = null,}) {
  return _then(_SurveyDraft(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SurveyStep,meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<Meal>,vendors: null == vendors ? _self._vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<Vendor>,
  ));
}


}

// dart format on

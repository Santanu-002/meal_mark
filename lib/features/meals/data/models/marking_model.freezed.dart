// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marking_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkingModel {

 bool get isAutomatic; int get autoDelay; bool get notifies;
/// Create a copy of MarkingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkingModelCopyWith<MarkingModel> get copyWith => _$MarkingModelCopyWithImpl<MarkingModel>(this as MarkingModel, _$identity);

  /// Serializes this MarkingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkingModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkingModel&&(identical(other.isAutomatic, _this.isAutomatic) || other.isAutomatic == _this.isAutomatic)&&(identical(other.autoDelay, _this.autoDelay) || other.autoDelay == _this.autoDelay)&&(identical(other.notifies, _this.notifies) || other.notifies == _this.notifies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkingModel;
  return Object.hash(runtimeType,_this.isAutomatic,_this.autoDelay,_this.notifies);
}

@override
String toString() {
  final _this = this as MarkingModel;
  return 'MarkingModel(isAutomatic: ${_this.isAutomatic}, autoDelay: ${_this.autoDelay}, notifies: ${_this.notifies})';
}


}

/// @nodoc
abstract mixin class $MarkingModelCopyWith<$Res>  {
  factory $MarkingModelCopyWith(MarkingModel value, $Res Function(MarkingModel) _then) = _$MarkingModelCopyWithImpl;
@useResult
$Res call({
 bool isAutomatic, int autoDelay, bool notifies
});




}
/// @nodoc
class _$MarkingModelCopyWithImpl<$Res>
    implements $MarkingModelCopyWith<$Res> {
  _$MarkingModelCopyWithImpl(this._self, this._then);

  final MarkingModel _self;
  final $Res Function(MarkingModel) _then;

/// Create a copy of MarkingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isAutomatic = null,Object? autoDelay = null,Object? notifies = null,}) {
  return _then(MarkingModel(
isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifies: null == notifies ? _self.notifies : notifies // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkingModel].
extension MarkingModelPatterns on MarkingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkingModel value)  $default,){
final _that = this;
switch (_that) {
case _MarkingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkingModel value)?  $default,){
final _that = this;
switch (_that) {
case _MarkingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isAutomatic,  int autoDelay,  bool notifies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkingModel() when $default != null:
return $default(_that.isAutomatic,_that.autoDelay,_that.notifies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isAutomatic,  int autoDelay,  bool notifies)  $default,) {final _that = this;
switch (_that) {
case _MarkingModel():
return $default(_that.isAutomatic,_that.autoDelay,_that.notifies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isAutomatic,  int autoDelay,  bool notifies)?  $default,) {final _that = this;
switch (_that) {
case _MarkingModel() when $default != null:
return $default(_that.isAutomatic,_that.autoDelay,_that.notifies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkingModel extends MarkingModel {
  const _MarkingModel({required this.isAutomatic, required this.autoDelay, required this.notifies}): super._();
  factory _MarkingModel.fromJson(Map<String, dynamic> json) => _$MarkingModelFromJson(json);

@override final  bool isAutomatic;
@override final  int autoDelay;
@override final  bool notifies;

/// Create a copy of MarkingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkingModelCopyWith<_MarkingModel> get copyWith => __$MarkingModelCopyWithImpl<_MarkingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkingModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkingModel&&(identical(other.isAutomatic, isAutomatic) || other.isAutomatic == isAutomatic)&&(identical(other.autoDelay, autoDelay) || other.autoDelay == autoDelay)&&(identical(other.notifies, notifies) || other.notifies == notifies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isAutomatic,autoDelay,notifies);
}

@override
String toString() {
    return 'MarkingModel(isAutomatic: $isAutomatic, autoDelay: $autoDelay, notifies: $notifies)';
}


}

/// @nodoc
abstract mixin class _$MarkingModelCopyWith<$Res> implements $MarkingModelCopyWith<$Res> {
  factory _$MarkingModelCopyWith(_MarkingModel value, $Res Function(_MarkingModel) _then) = __$MarkingModelCopyWithImpl;
@override @useResult
$Res call({
 bool isAutomatic, int autoDelay, bool notifies
});




}
/// @nodoc
class __$MarkingModelCopyWithImpl<$Res>
    implements _$MarkingModelCopyWith<$Res> {
  __$MarkingModelCopyWithImpl(this._self, this._then);

  final _MarkingModel _self;
  final $Res Function(_MarkingModel) _then;

/// Create a copy of MarkingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isAutomatic = null,Object? autoDelay = null,Object? notifies = null,}) {
  return _then(_MarkingModel(
isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,autoDelay: null == autoDelay ? _self.autoDelay : autoDelay // ignore: cast_nullable_to_non_nullable
as int,notifies: null == notifies ? _self.notifies : notifies // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

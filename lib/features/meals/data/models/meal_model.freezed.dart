// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MealModel {

 String get id; String get name; MealIcon get icon; DateTime get startsOn; int get halfPlates; bool get isBlankNotTaken; List<MealDayModel> get days; LabelColor? get color;
/// Create a copy of MealModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealModelCopyWith<MealModel> get copyWith => _$MealModelCopyWithImpl<MealModel>(this as MealModel, _$identity);

  /// Serializes this MealModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.halfPlates, _this.halfPlates) || other.halfPlates == _this.halfPlates)&&(identical(other.isBlankNotTaken, _this.isBlankNotTaken) || other.isBlankNotTaken == _this.isBlankNotTaken)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.icon,_this.startsOn,_this.halfPlates,_this.isBlankNotTaken,const DeepCollectionEquality().hash(_this.days),_this.color);
}

@override
String toString() {
  final _this = this as MealModel;
  return 'MealModel(id: ${_this.id}, name: ${_this.name}, icon: ${_this.icon}, startsOn: ${_this.startsOn}, halfPlates: ${_this.halfPlates}, isBlankNotTaken: ${_this.isBlankNotTaken}, days: ${_this.days}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $MealModelCopyWith<$Res>  {
  factory $MealModelCopyWith(MealModel value, $Res Function(MealModel) _then) = _$MealModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, MealIcon icon, DateTime startsOn, int halfPlates, bool isBlankNotTaken, List<MealDayModel> days, LabelColor? color
});




}
/// @nodoc
class _$MealModelCopyWithImpl<$Res>
    implements $MealModelCopyWith<$Res> {
  _$MealModelCopyWithImpl(this._self, this._then);

  final MealModel _self;
  final $Res Function(MealModel) _then;

/// Create a copy of MealModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? startsOn = null,Object? halfPlates = null,Object? isBlankNotTaken = null,Object? days = null,Object? color = freezed,}) {
  return _then(MealModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as MealIcon,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,halfPlates: null == halfPlates ? _self.halfPlates : halfPlates // ignore: cast_nullable_to_non_nullable
as int,isBlankNotTaken: null == isBlankNotTaken ? _self.isBlankNotTaken : isBlankNotTaken // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<MealDayModel>,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as LabelColor?,
  ));
}

}


/// Adds pattern-matching-related methods to [MealModel].
extension MealModelPatterns on MealModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealModel value)  $default,){
final _that = this;
switch (_that) {
case _MealModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealModel value)?  $default,){
final _that = this;
switch (_that) {
case _MealModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  MealIcon icon,  DateTime startsOn,  int halfPlates,  bool isBlankNotTaken,  List<MealDayModel> days,  LabelColor? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealModel() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.startsOn,_that.halfPlates,_that.isBlankNotTaken,_that.days,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  MealIcon icon,  DateTime startsOn,  int halfPlates,  bool isBlankNotTaken,  List<MealDayModel> days,  LabelColor? color)  $default,) {final _that = this;
switch (_that) {
case _MealModel():
return $default(_that.id,_that.name,_that.icon,_that.startsOn,_that.halfPlates,_that.isBlankNotTaken,_that.days,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  MealIcon icon,  DateTime startsOn,  int halfPlates,  bool isBlankNotTaken,  List<MealDayModel> days,  LabelColor? color)?  $default,) {final _that = this;
switch (_that) {
case _MealModel() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.startsOn,_that.halfPlates,_that.isBlankNotTaken,_that.days,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealModel extends MealModel {
  const _MealModel({required this.id, required this.name, required this.icon, required this.startsOn, required this.halfPlates, required this.isBlankNotTaken, required  List<MealDayModel> days, this.color}): _days = days,super._();
  factory _MealModel.fromJson(Map<String, dynamic> json) => _$MealModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  MealIcon icon;
@override final  DateTime startsOn;
@override final  int halfPlates;
@override final  bool isBlankNotTaken;
 final  List<MealDayModel> _days;
@override List<MealDayModel> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  LabelColor? color;

/// Create a copy of MealModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealModelCopyWith<_MealModel> get copyWith => __$MealModelCopyWithImpl<_MealModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.halfPlates, halfPlates) || other.halfPlates == halfPlates)&&(identical(other.isBlankNotTaken, isBlankNotTaken) || other.isBlankNotTaken == isBlankNotTaken)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,icon,startsOn,halfPlates,isBlankNotTaken,const DeepCollectionEquality().hash(_days),color);
}

@override
String toString() {
    return 'MealModel(id: $id, name: $name, icon: $icon, startsOn: $startsOn, halfPlates: $halfPlates, isBlankNotTaken: $isBlankNotTaken, days: $days, color: $color)';
}


}

/// @nodoc
abstract mixin class _$MealModelCopyWith<$Res> implements $MealModelCopyWith<$Res> {
  factory _$MealModelCopyWith(_MealModel value, $Res Function(_MealModel) _then) = __$MealModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, MealIcon icon, DateTime startsOn, int halfPlates, bool isBlankNotTaken, List<MealDayModel> days, LabelColor? color
});




}
/// @nodoc
class __$MealModelCopyWithImpl<$Res>
    implements _$MealModelCopyWith<$Res> {
  __$MealModelCopyWithImpl(this._self, this._then);

  final _MealModel _self;
  final $Res Function(_MealModel) _then;

/// Create a copy of MealModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? startsOn = null,Object? halfPlates = null,Object? isBlankNotTaken = null,Object? days = null,Object? color = freezed,}) {
  return _then(_MealModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as MealIcon,startsOn: null == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as DateTime,halfPlates: null == halfPlates ? _self.halfPlates : halfPlates // ignore: cast_nullable_to_non_nullable
as int,isBlankNotTaken: null == isBlankNotTaken ? _self.isBlankNotTaken : isBlankNotTaken // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<MealDayModel>,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as LabelColor?,
  ));
}


}


/// @nodoc
mixin _$MealDayModel {

 bool get isOff; String? get vendorId; int? get minute;
/// Create a copy of MealDayModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealDayModelCopyWith<MealDayModel> get copyWith => _$MealDayModelCopyWithImpl<MealDayModel>(this as MealDayModel, _$identity);

  /// Serializes this MealDayModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealDayModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealDayModel&&(identical(other.isOff, _this.isOff) || other.isOff == _this.isOff)&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.minute, _this.minute) || other.minute == _this.minute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealDayModel;
  return Object.hash(runtimeType,_this.isOff,_this.vendorId,_this.minute);
}

@override
String toString() {
  final _this = this as MealDayModel;
  return 'MealDayModel(isOff: ${_this.isOff}, vendorId: ${_this.vendorId}, minute: ${_this.minute})';
}


}

/// @nodoc
abstract mixin class $MealDayModelCopyWith<$Res>  {
  factory $MealDayModelCopyWith(MealDayModel value, $Res Function(MealDayModel) _then) = _$MealDayModelCopyWithImpl;
@useResult
$Res call({
 bool isOff, String? vendorId, int? minute
});




}
/// @nodoc
class _$MealDayModelCopyWithImpl<$Res>
    implements $MealDayModelCopyWith<$Res> {
  _$MealDayModelCopyWithImpl(this._self, this._then);

  final MealDayModel _self;
  final $Res Function(MealDayModel) _then;

/// Create a copy of MealDayModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOff = null,Object? vendorId = freezed,Object? minute = freezed,}) {
  return _then(MealDayModel(
isOff: null == isOff ? _self.isOff : isOff // ignore: cast_nullable_to_non_nullable
as bool,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MealDayModel].
extension MealDayModelPatterns on MealDayModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealDayModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealDayModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealDayModel value)  $default,){
final _that = this;
switch (_that) {
case _MealDayModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealDayModel value)?  $default,){
final _that = this;
switch (_that) {
case _MealDayModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOff,  String? vendorId,  int? minute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealDayModel() when $default != null:
return $default(_that.isOff,_that.vendorId,_that.minute);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOff,  String? vendorId,  int? minute)  $default,) {final _that = this;
switch (_that) {
case _MealDayModel():
return $default(_that.isOff,_that.vendorId,_that.minute);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOff,  String? vendorId,  int? minute)?  $default,) {final _that = this;
switch (_that) {
case _MealDayModel() when $default != null:
return $default(_that.isOff,_that.vendorId,_that.minute);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealDayModel implements MealDayModel {
  const _MealDayModel({required this.isOff, this.vendorId, this.minute});
  factory _MealDayModel.fromJson(Map<String, dynamic> json) => _$MealDayModelFromJson(json);

@override final  bool isOff;
@override final  String? vendorId;
@override final  int? minute;

/// Create a copy of MealDayModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealDayModelCopyWith<_MealDayModel> get copyWith => __$MealDayModelCopyWithImpl<_MealDayModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealDayModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealDayModel&&(identical(other.isOff, isOff) || other.isOff == isOff)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.minute, minute) || other.minute == minute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isOff,vendorId,minute);
}

@override
String toString() {
    return 'MealDayModel(isOff: $isOff, vendorId: $vendorId, minute: $minute)';
}


}

/// @nodoc
abstract mixin class _$MealDayModelCopyWith<$Res> implements $MealDayModelCopyWith<$Res> {
  factory _$MealDayModelCopyWith(_MealDayModel value, $Res Function(_MealDayModel) _then) = __$MealDayModelCopyWithImpl;
@override @useResult
$Res call({
 bool isOff, String? vendorId, int? minute
});




}
/// @nodoc
class __$MealDayModelCopyWithImpl<$Res>
    implements _$MealDayModelCopyWith<$Res> {
  __$MealDayModelCopyWithImpl(this._self, this._then);

  final _MealDayModel _self;
  final $Res Function(_MealDayModel) _then;

/// Create a copy of MealDayModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOff = null,Object? vendorId = freezed,Object? minute = freezed,}) {
  return _then(_MealDayModel(
isOff: null == isOff ? _self.isOff : isOff // ignore: cast_nullable_to_non_nullable
as bool,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on

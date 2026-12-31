// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'holiday_rule_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HolidayRuleModel {

 String get id; HolidayDatesModel get dates; String? get mealId; String? get vendorId; int? get minute;
/// Create a copy of HolidayRuleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolidayRuleModelCopyWith<HolidayRuleModel> get copyWith => _$HolidayRuleModelCopyWithImpl<HolidayRuleModel>(this as HolidayRuleModel, _$identity);

  /// Serializes this HolidayRuleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HolidayRuleModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HolidayRuleModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dates, _this.dates) || other.dates == _this.dates)&&(identical(other.mealId, _this.mealId) || other.mealId == _this.mealId)&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.minute, _this.minute) || other.minute == _this.minute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HolidayRuleModel;
  return Object.hash(runtimeType,_this.id,_this.dates,_this.mealId,_this.vendorId,_this.minute);
}

@override
String toString() {
  final _this = this as HolidayRuleModel;
  return 'HolidayRuleModel(id: ${_this.id}, dates: ${_this.dates}, mealId: ${_this.mealId}, vendorId: ${_this.vendorId}, minute: ${_this.minute})';
}


}

/// @nodoc
abstract mixin class $HolidayRuleModelCopyWith<$Res>  {
  factory $HolidayRuleModelCopyWith(HolidayRuleModel value, $Res Function(HolidayRuleModel) _then) = _$HolidayRuleModelCopyWithImpl;
@useResult
$Res call({
 String id, HolidayDatesModel dates, String? mealId, String? vendorId, int? minute
});


$HolidayDatesModelCopyWith<$Res> get dates;

}
/// @nodoc
class _$HolidayRuleModelCopyWithImpl<$Res>
    implements $HolidayRuleModelCopyWith<$Res> {
  _$HolidayRuleModelCopyWithImpl(this._self, this._then);

  final HolidayRuleModel _self;
  final $Res Function(HolidayRuleModel) _then;

/// Create a copy of HolidayRuleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dates = null,Object? mealId = freezed,Object? vendorId = freezed,Object? minute = freezed,}) {
  return _then(HolidayRuleModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dates: null == dates ? _self.dates : dates // ignore: cast_nullable_to_non_nullable
as HolidayDatesModel,mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of HolidayRuleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HolidayDatesModelCopyWith<$Res> get dates {
  
  return $HolidayDatesModelCopyWith<$Res>(_self.dates, (value) {
    return _then(_self.copyWith(dates: value));
  });
}
}


/// Adds pattern-matching-related methods to [HolidayRuleModel].
extension HolidayRuleModelPatterns on HolidayRuleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HolidayRuleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HolidayRuleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HolidayRuleModel value)  $default,){
final _that = this;
switch (_that) {
case _HolidayRuleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HolidayRuleModel value)?  $default,){
final _that = this;
switch (_that) {
case _HolidayRuleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  HolidayDatesModel dates,  String? mealId,  String? vendorId,  int? minute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HolidayRuleModel() when $default != null:
return $default(_that.id,_that.dates,_that.mealId,_that.vendorId,_that.minute);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  HolidayDatesModel dates,  String? mealId,  String? vendorId,  int? minute)  $default,) {final _that = this;
switch (_that) {
case _HolidayRuleModel():
return $default(_that.id,_that.dates,_that.mealId,_that.vendorId,_that.minute);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  HolidayDatesModel dates,  String? mealId,  String? vendorId,  int? minute)?  $default,) {final _that = this;
switch (_that) {
case _HolidayRuleModel() when $default != null:
return $default(_that.id,_that.dates,_that.mealId,_that.vendorId,_that.minute);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HolidayRuleModel extends HolidayRuleModel {
  const _HolidayRuleModel({required this.id, required this.dates, this.mealId, this.vendorId, this.minute}): super._();
  factory _HolidayRuleModel.fromJson(Map<String, dynamic> json) => _$HolidayRuleModelFromJson(json);

@override final  String id;
@override final  HolidayDatesModel dates;
@override final  String? mealId;
@override final  String? vendorId;
@override final  int? minute;

/// Create a copy of HolidayRuleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HolidayRuleModelCopyWith<_HolidayRuleModel> get copyWith => __$HolidayRuleModelCopyWithImpl<_HolidayRuleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HolidayRuleModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HolidayRuleModel&&(identical(other.id, id) || other.id == id)&&(identical(other.dates, dates) || other.dates == dates)&&(identical(other.mealId, mealId) || other.mealId == mealId)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.minute, minute) || other.minute == minute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,dates,mealId,vendorId,minute);
}

@override
String toString() {
    return 'HolidayRuleModel(id: $id, dates: $dates, mealId: $mealId, vendorId: $vendorId, minute: $minute)';
}


}

/// @nodoc
abstract mixin class _$HolidayRuleModelCopyWith<$Res> implements $HolidayRuleModelCopyWith<$Res> {
  factory _$HolidayRuleModelCopyWith(_HolidayRuleModel value, $Res Function(_HolidayRuleModel) _then) = __$HolidayRuleModelCopyWithImpl;
@override @useResult
$Res call({
 String id, HolidayDatesModel dates, String? mealId, String? vendorId, int? minute
});


@override $HolidayDatesModelCopyWith<$Res> get dates;

}
/// @nodoc
class __$HolidayRuleModelCopyWithImpl<$Res>
    implements _$HolidayRuleModelCopyWith<$Res> {
  __$HolidayRuleModelCopyWithImpl(this._self, this._then);

  final _HolidayRuleModel _self;
  final $Res Function(_HolidayRuleModel) _then;

/// Create a copy of HolidayRuleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dates = null,Object? mealId = freezed,Object? vendorId = freezed,Object? minute = freezed,}) {
  return _then(_HolidayRuleModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dates: null == dates ? _self.dates : dates // ignore: cast_nullable_to_non_nullable
as HolidayDatesModel,mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,vendorId: freezed == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String?,minute: freezed == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of HolidayRuleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HolidayDatesModelCopyWith<$Res> get dates {
  
  return $HolidayDatesModelCopyWith<$Res>(_self.dates, (value) {
    return _then(_self.copyWith(dates: value));
  });
}
}

HolidayDatesModel _$HolidayDatesModelFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'range':
          return _Range.fromJson(
            json
          );
                case 'monthly':
          return _Monthly.fromJson(
            json
          );
                case 'alternate':
          return _Alternate.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'HolidayDatesModel',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$HolidayDatesModel {



  /// Serializes this HolidayDatesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HolidayDatesModel);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HolidayDatesModel()';
}


}

/// @nodoc
class $HolidayDatesModelCopyWith<$Res>  {
$HolidayDatesModelCopyWith(HolidayDatesModel _, $Res Function(HolidayDatesModel) __);
}


/// Adds pattern-matching-related methods to [HolidayDatesModel].
extension HolidayDatesModelPatterns on HolidayDatesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Range value)?  range,TResult Function( _Monthly value)?  monthly,TResult Function( _Alternate value)?  alternate,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Range() when range != null:
return range(_that);case _Monthly() when monthly != null:
return monthly(_that);case _Alternate() when alternate != null:
return alternate(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Range value)  range,required TResult Function( _Monthly value)  monthly,required TResult Function( _Alternate value)  alternate,}){
final _that = this;
switch (_that) {
case _Range():
return range(_that);case _Monthly():
return monthly(_that);case _Alternate():
return alternate(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Range value)?  range,TResult? Function( _Monthly value)?  monthly,TResult? Function( _Alternate value)?  alternate,}){
final _that = this;
switch (_that) {
case _Range() when range != null:
return range(_that);case _Monthly() when monthly != null:
return monthly(_that);case _Alternate() when alternate != null:
return alternate(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime from,  DateTime? to)?  range,TResult Function( int weekday,  Set<int> weeks)?  monthly,TResult Function( DateTime from)?  alternate,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Range() when range != null:
return range(_that.from,_that.to);case _Monthly() when monthly != null:
return monthly(_that.weekday,_that.weeks);case _Alternate() when alternate != null:
return alternate(_that.from);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime from,  DateTime? to)  range,required TResult Function( int weekday,  Set<int> weeks)  monthly,required TResult Function( DateTime from)  alternate,}) {final _that = this;
switch (_that) {
case _Range():
return range(_that.from,_that.to);case _Monthly():
return monthly(_that.weekday,_that.weeks);case _Alternate():
return alternate(_that.from);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime from,  DateTime? to)?  range,TResult? Function( int weekday,  Set<int> weeks)?  monthly,TResult? Function( DateTime from)?  alternate,}) {final _that = this;
switch (_that) {
case _Range() when range != null:
return range(_that.from,_that.to);case _Monthly() when monthly != null:
return monthly(_that.weekday,_that.weeks);case _Alternate() when alternate != null:
return alternate(_that.from);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Range extends HolidayDatesModel {
  const _Range({required this.from, this.to,  String? $type}): $type = $type ?? 'range',super._();
  factory _Range.fromJson(Map<String, dynamic> json) => _$RangeFromJson(json);

 final  DateTime from;
 final  DateTime? to;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of HolidayDatesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RangeCopyWith<_Range> get copyWith => __$RangeCopyWithImpl<_Range>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Range&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,from,to);
}

@override
String toString() {
    return 'HolidayDatesModel.range(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$RangeCopyWith<$Res> implements $HolidayDatesModelCopyWith<$Res> {
  factory _$RangeCopyWith(_Range value, $Res Function(_Range) _then) = __$RangeCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime? to
});




}
/// @nodoc
class __$RangeCopyWithImpl<$Res>
    implements _$RangeCopyWith<$Res> {
  __$RangeCopyWithImpl(this._self, this._then);

  final _Range _self;
  final $Res Function(_Range) _then;

/// Create a copy of HolidayDatesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = freezed,}) {
  return _then(_Range(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _Monthly extends HolidayDatesModel {
  const _Monthly({required this.weekday, required  Set<int> weeks,  String? $type}): _weeks = weeks,$type = $type ?? 'monthly',super._();
  factory _Monthly.fromJson(Map<String, dynamic> json) => _$MonthlyFromJson(json);

 final  int weekday;
 final  Set<int> _weeks;
 Set<int> get weeks {
  if (_weeks is EqualUnmodifiableSetView) return _weeks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_weeks);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of HolidayDatesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyCopyWith<_Monthly> get copyWith => __$MonthlyCopyWithImpl<_Monthly>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Monthly&&(identical(other.weekday, weekday) || other.weekday == weekday)&&const DeepCollectionEquality().equals(other.weeks, _weeks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekday,const DeepCollectionEquality().hash(_weeks));
}

@override
String toString() {
    return 'HolidayDatesModel.monthly(weekday: $weekday, weeks: $weeks)';
}


}

/// @nodoc
abstract mixin class _$MonthlyCopyWith<$Res> implements $HolidayDatesModelCopyWith<$Res> {
  factory _$MonthlyCopyWith(_Monthly value, $Res Function(_Monthly) _then) = __$MonthlyCopyWithImpl;
@useResult
$Res call({
 int weekday, Set<int> weeks
});




}
/// @nodoc
class __$MonthlyCopyWithImpl<$Res>
    implements _$MonthlyCopyWith<$Res> {
  __$MonthlyCopyWithImpl(this._self, this._then);

  final _Monthly _self;
  final $Res Function(_Monthly) _then;

/// Create a copy of HolidayDatesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weekday = null,Object? weeks = null,}) {
  return _then(_Monthly(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,weeks: null == weeks ? _self._weeks : weeks // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _Alternate extends HolidayDatesModel {
  const _Alternate({required this.from,  String? $type}): $type = $type ?? 'alternate',super._();
  factory _Alternate.fromJson(Map<String, dynamic> json) => _$AlternateFromJson(json);

 final  DateTime from;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of HolidayDatesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlternateCopyWith<_Alternate> get copyWith => __$AlternateCopyWithImpl<_Alternate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlternateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Alternate&&(identical(other.from, from) || other.from == from));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,from);
}

@override
String toString() {
    return 'HolidayDatesModel.alternate(from: $from)';
}


}

/// @nodoc
abstract mixin class _$AlternateCopyWith<$Res> implements $HolidayDatesModelCopyWith<$Res> {
  factory _$AlternateCopyWith(_Alternate value, $Res Function(_Alternate) _then) = __$AlternateCopyWithImpl;
@useResult
$Res call({
 DateTime from
});




}
/// @nodoc
class __$AlternateCopyWithImpl<$Res>
    implements _$AlternateCopyWith<$Res> {
  __$AlternateCopyWithImpl(this._self, this._then);

  final _Alternate _self;
  final $Res Function(_Alternate) _then;

/// Create a copy of HolidayDatesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,}) {
  return _then(_Alternate(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on

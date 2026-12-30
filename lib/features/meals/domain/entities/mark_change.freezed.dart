// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MarkChange {

 String get id; DateTime get changedAt; MealMark get mark; ChangeReason? get reason;/// The user's own words, for [ChangeReason.other].
 String? get note;
/// Create a copy of MarkChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkChangeCopyWith<MarkChange> get copyWith => _$MarkChangeCopyWithImpl<MarkChange>(this as MarkChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MarkChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkChange&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.changedAt, _this.changedAt) || other.changedAt == _this.changedAt)&&(identical(other.mark, _this.mark) || other.mark == _this.mark)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as MarkChange;
  return Object.hash(runtimeType,_this.id,_this.changedAt,_this.mark,_this.reason,_this.note);
}

@override
String toString() {
  final _this = this as MarkChange;
  return 'MarkChange(id: ${_this.id}, changedAt: ${_this.changedAt}, mark: ${_this.mark}, reason: ${_this.reason}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $MarkChangeCopyWith<$Res>  {
  factory $MarkChangeCopyWith(MarkChange value, $Res Function(MarkChange) _then) = _$MarkChangeCopyWithImpl;
@useResult
$Res call({
 String id, DateTime changedAt, MealMark mark, ChangeReason? reason, String? note
});


$MealMarkCopyWith<$Res> get mark;

}
/// @nodoc
class _$MarkChangeCopyWithImpl<$Res>
    implements $MarkChangeCopyWith<$Res> {
  _$MarkChangeCopyWithImpl(this._self, this._then);

  final MarkChange _self;
  final $Res Function(MarkChange) _then;

/// Create a copy of MarkChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? changedAt = null,Object? mark = null,Object? reason = freezed,Object? note = freezed,}) {
  return _then(MarkChange(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mark: null == mark ? _self.mark : mark // ignore: cast_nullable_to_non_nullable
as MealMark,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ChangeReason?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MarkChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealMarkCopyWith<$Res> get mark {
  
  return $MealMarkCopyWith<$Res>(_self.mark, (value) {
    return _then(_self.copyWith(mark: value));
  });
}
}


/// Adds pattern-matching-related methods to [MarkChange].
extension MarkChangePatterns on MarkChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkChange value)  $default,){
final _that = this;
switch (_that) {
case _MarkChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkChange value)?  $default,){
final _that = this;
switch (_that) {
case _MarkChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime changedAt,  MealMark mark,  ChangeReason? reason,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkChange() when $default != null:
return $default(_that.id,_that.changedAt,_that.mark,_that.reason,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime changedAt,  MealMark mark,  ChangeReason? reason,  String? note)  $default,) {final _that = this;
switch (_that) {
case _MarkChange():
return $default(_that.id,_that.changedAt,_that.mark,_that.reason,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime changedAt,  MealMark mark,  ChangeReason? reason,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _MarkChange() when $default != null:
return $default(_that.id,_that.changedAt,_that.mark,_that.reason,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _MarkChange implements MarkChange {
  const _MarkChange({required this.id, required this.changedAt, required this.mark, this.reason, this.note});
  

@override final  String id;
@override final  DateTime changedAt;
@override final  MealMark mark;
@override final  ChangeReason? reason;
/// The user's own words, for [ChangeReason.other].
@override final  String? note;

/// Create a copy of MarkChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkChangeCopyWith<_MarkChange> get copyWith => __$MarkChangeCopyWithImpl<_MarkChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkChange&&(identical(other.id, id) || other.id == id)&&(identical(other.changedAt, changedAt) || other.changedAt == changedAt)&&(identical(other.mark, mark) || other.mark == mark)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,changedAt,mark,reason,note);
}

@override
String toString() {
    return 'MarkChange(id: $id, changedAt: $changedAt, mark: $mark, reason: $reason, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MarkChangeCopyWith<$Res> implements $MarkChangeCopyWith<$Res> {
  factory _$MarkChangeCopyWith(_MarkChange value, $Res Function(_MarkChange) _then) = __$MarkChangeCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime changedAt, MealMark mark, ChangeReason? reason, String? note
});


@override $MealMarkCopyWith<$Res> get mark;

}
/// @nodoc
class __$MarkChangeCopyWithImpl<$Res>
    implements _$MarkChangeCopyWith<$Res> {
  __$MarkChangeCopyWithImpl(this._self, this._then);

  final _MarkChange _self;
  final $Res Function(_MarkChange) _then;

/// Create a copy of MarkChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? changedAt = null,Object? mark = null,Object? reason = freezed,Object? note = freezed,}) {
  return _then(_MarkChange(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mark: null == mark ? _self.mark : mark // ignore: cast_nullable_to_non_nullable
as MealMark,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ChangeReason?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MarkChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealMarkCopyWith<$Res> get mark {
  
  return $MealMarkCopyWith<$Res>(_self.mark, (value) {
    return _then(_self.copyWith(mark: value));
  });
}
}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VendorEntry {

 String get id; String get vendorId; EntryKind get kind; int get amountPaise; DateTime get date;/// A payment for meals from this date on only. Null pays for anything.
 DateTime? get useFrom; String? get note;
/// Create a copy of VendorEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VendorEntryCopyWith<VendorEntry> get copyWith => _$VendorEntryCopyWithImpl<VendorEntry>(this as VendorEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VendorEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VendorEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.vendorId, _this.vendorId) || other.vendorId == _this.vendorId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.amountPaise, _this.amountPaise) || other.amountPaise == _this.amountPaise)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.useFrom, _this.useFrom) || other.useFrom == _this.useFrom)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as VendorEntry;
  return Object.hash(runtimeType,_this.id,_this.vendorId,_this.kind,_this.amountPaise,_this.date,_this.useFrom,_this.note);
}

@override
String toString() {
  final _this = this as VendorEntry;
  return 'VendorEntry(id: ${_this.id}, vendorId: ${_this.vendorId}, kind: ${_this.kind}, amountPaise: ${_this.amountPaise}, date: ${_this.date}, useFrom: ${_this.useFrom}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $VendorEntryCopyWith<$Res>  {
  factory $VendorEntryCopyWith(VendorEntry value, $Res Function(VendorEntry) _then) = _$VendorEntryCopyWithImpl;
@useResult
$Res call({
 String id, String vendorId, EntryKind kind, int amountPaise, DateTime date, DateTime? useFrom, String? note
});




}
/// @nodoc
class _$VendorEntryCopyWithImpl<$Res>
    implements $VendorEntryCopyWith<$Res> {
  _$VendorEntryCopyWithImpl(this._self, this._then);

  final VendorEntry _self;
  final $Res Function(VendorEntry) _then;

/// Create a copy of VendorEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? vendorId = null,Object? kind = null,Object? amountPaise = null,Object? date = null,Object? useFrom = freezed,Object? note = freezed,}) {
  return _then(VendorEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,amountPaise: null == amountPaise ? _self.amountPaise : amountPaise // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,useFrom: freezed == useFrom ? _self.useFrom : useFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VendorEntry].
extension VendorEntryPatterns on VendorEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VendorEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VendorEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VendorEntry value)  $default,){
final _that = this;
switch (_that) {
case _VendorEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VendorEntry value)?  $default,){
final _that = this;
switch (_that) {
case _VendorEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String vendorId,  EntryKind kind,  int amountPaise,  DateTime date,  DateTime? useFrom,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VendorEntry() when $default != null:
return $default(_that.id,_that.vendorId,_that.kind,_that.amountPaise,_that.date,_that.useFrom,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String vendorId,  EntryKind kind,  int amountPaise,  DateTime date,  DateTime? useFrom,  String? note)  $default,) {final _that = this;
switch (_that) {
case _VendorEntry():
return $default(_that.id,_that.vendorId,_that.kind,_that.amountPaise,_that.date,_that.useFrom,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String vendorId,  EntryKind kind,  int amountPaise,  DateTime date,  DateTime? useFrom,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _VendorEntry() when $default != null:
return $default(_that.id,_that.vendorId,_that.kind,_that.amountPaise,_that.date,_that.useFrom,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _VendorEntry extends VendorEntry {
  const _VendorEntry({required this.id, required this.vendorId, required this.kind, required this.amountPaise, required this.date, this.useFrom, this.note}): super._();
  

@override final  String id;
@override final  String vendorId;
@override final  EntryKind kind;
@override final  int amountPaise;
@override final  DateTime date;
/// A payment for meals from this date on only. Null pays for anything.
@override final  DateTime? useFrom;
@override final  String? note;

/// Create a copy of VendorEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VendorEntryCopyWith<_VendorEntry> get copyWith => __$VendorEntryCopyWithImpl<_VendorEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VendorEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.amountPaise, amountPaise) || other.amountPaise == amountPaise)&&(identical(other.date, date) || other.date == date)&&(identical(other.useFrom, useFrom) || other.useFrom == useFrom)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,vendorId,kind,amountPaise,date,useFrom,note);
}

@override
String toString() {
    return 'VendorEntry(id: $id, vendorId: $vendorId, kind: $kind, amountPaise: $amountPaise, date: $date, useFrom: $useFrom, note: $note)';
}


}

/// @nodoc
abstract mixin class _$VendorEntryCopyWith<$Res> implements $VendorEntryCopyWith<$Res> {
  factory _$VendorEntryCopyWith(_VendorEntry value, $Res Function(_VendorEntry) _then) = __$VendorEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String vendorId, EntryKind kind, int amountPaise, DateTime date, DateTime? useFrom, String? note
});




}
/// @nodoc
class __$VendorEntryCopyWithImpl<$Res>
    implements _$VendorEntryCopyWith<$Res> {
  __$VendorEntryCopyWithImpl(this._self, this._then);

  final _VendorEntry _self;
  final $Res Function(_VendorEntry) _then;

/// Create a copy of VendorEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? vendorId = null,Object? kind = null,Object? amountPaise = null,Object? date = null,Object? useFrom = freezed,Object? note = freezed,}) {
  return _then(_VendorEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,amountPaise: null == amountPaise ? _self.amountPaise : amountPaise // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,useFrom: freezed == useFrom ? _self.useFrom : useFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

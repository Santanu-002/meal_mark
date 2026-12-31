// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_row_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncedRowModel {

 String get kind; String get key; Map<String, Object?>? get data; bool get isAutomatic; DateTime get changedAt; int get revision;
/// Create a copy of SyncedRowModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncedRowModelCopyWith<SyncedRowModel> get copyWith => _$SyncedRowModelCopyWithImpl<SyncedRowModel>(this as SyncedRowModel, _$identity);

  /// Serializes this SyncedRowModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncedRowModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncedRowModel&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.key, _this.key) || other.key == _this.key)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.isAutomatic, _this.isAutomatic) || other.isAutomatic == _this.isAutomatic)&&(identical(other.changedAt, _this.changedAt) || other.changedAt == _this.changedAt)&&(identical(other.revision, _this.revision) || other.revision == _this.revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncedRowModel;
  return Object.hash(runtimeType,_this.kind,_this.key,const DeepCollectionEquality().hash(_this.data),_this.isAutomatic,_this.changedAt,_this.revision);
}

@override
String toString() {
  final _this = this as SyncedRowModel;
  return 'SyncedRowModel(kind: ${_this.kind}, key: ${_this.key}, data: ${_this.data}, isAutomatic: ${_this.isAutomatic}, changedAt: ${_this.changedAt}, revision: ${_this.revision})';
}


}

/// @nodoc
abstract mixin class $SyncedRowModelCopyWith<$Res>  {
  factory $SyncedRowModelCopyWith(SyncedRowModel value, $Res Function(SyncedRowModel) _then) = _$SyncedRowModelCopyWithImpl;
@useResult
$Res call({
 String kind, String key, Map<String, Object?>? data, bool isAutomatic, DateTime changedAt, int revision
});




}
/// @nodoc
class _$SyncedRowModelCopyWithImpl<$Res>
    implements $SyncedRowModelCopyWith<$Res> {
  _$SyncedRowModelCopyWithImpl(this._self, this._then);

  final SyncedRowModel _self;
  final $Res Function(SyncedRowModel) _then;

/// Create a copy of SyncedRowModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? key = null,Object? data = freezed,Object? isAutomatic = null,Object? changedAt = null,Object? revision = null,}) {
  return _then(SyncedRowModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>?,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncedRowModel].
extension SyncedRowModelPatterns on SyncedRowModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncedRowModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncedRowModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncedRowModel value)  $default,){
final _that = this;
switch (_that) {
case _SyncedRowModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncedRowModel value)?  $default,){
final _that = this;
switch (_that) {
case _SyncedRowModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String key,  Map<String, Object?>? data,  bool isAutomatic,  DateTime changedAt,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncedRowModel() when $default != null:
return $default(_that.kind,_that.key,_that.data,_that.isAutomatic,_that.changedAt,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String key,  Map<String, Object?>? data,  bool isAutomatic,  DateTime changedAt,  int revision)  $default,) {final _that = this;
switch (_that) {
case _SyncedRowModel():
return $default(_that.kind,_that.key,_that.data,_that.isAutomatic,_that.changedAt,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String key,  Map<String, Object?>? data,  bool isAutomatic,  DateTime changedAt,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _SyncedRowModel() when $default != null:
return $default(_that.kind,_that.key,_that.data,_that.isAutomatic,_that.changedAt,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncedRowModel extends SyncedRowModel {
  const _SyncedRowModel({required this.kind, required this.key, required  Map<String, Object?>? data, required this.isAutomatic, required this.changedAt, required this.revision}): _data = data,super._();
  factory _SyncedRowModel.fromJson(Map<String, dynamic> json) => _$SyncedRowModelFromJson(json);

@override final  String kind;
@override final  String key;
 final  Map<String, Object?>? _data;
@override Map<String, Object?>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  bool isAutomatic;
@override final  DateTime changedAt;
@override final  int revision;

/// Create a copy of SyncedRowModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncedRowModelCopyWith<_SyncedRowModel> get copyWith => __$SyncedRowModelCopyWithImpl<_SyncedRowModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncedRowModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncedRowModel&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.isAutomatic, isAutomatic) || other.isAutomatic == isAutomatic)&&(identical(other.changedAt, changedAt) || other.changedAt == changedAt)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,key,const DeepCollectionEquality().hash(_data),isAutomatic,changedAt,revision);
}

@override
String toString() {
    return 'SyncedRowModel(kind: $kind, key: $key, data: $data, isAutomatic: $isAutomatic, changedAt: $changedAt, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$SyncedRowModelCopyWith<$Res> implements $SyncedRowModelCopyWith<$Res> {
  factory _$SyncedRowModelCopyWith(_SyncedRowModel value, $Res Function(_SyncedRowModel) _then) = __$SyncedRowModelCopyWithImpl;
@override @useResult
$Res call({
 String kind, String key, Map<String, Object?>? data, bool isAutomatic, DateTime changedAt, int revision
});




}
/// @nodoc
class __$SyncedRowModelCopyWithImpl<$Res>
    implements _$SyncedRowModelCopyWith<$Res> {
  __$SyncedRowModelCopyWithImpl(this._self, this._then);

  final _SyncedRowModel _self;
  final $Res Function(_SyncedRowModel) _then;

/// Create a copy of SyncedRowModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? key = null,Object? data = freezed,Object? isAutomatic = null,Object? changedAt = null,Object? revision = null,}) {
  return _then(_SyncedRowModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>?,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SyncChangeModel {

 String get kind; String get key; Map<String, Object?>? get data; bool get isAutomatic; DateTime get changedAt; int get baseRevision;/// Its place in the queue on this device.
@JsonKey(includeToJson: false, includeFromJson: false) int get changeNumber;
/// Create a copy of SyncChangeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncChangeModelCopyWith<SyncChangeModel> get copyWith => _$SyncChangeModelCopyWithImpl<SyncChangeModel>(this as SyncChangeModel, _$identity);

  /// Serializes this SyncChangeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncChangeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncChangeModel&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.key, _this.key) || other.key == _this.key)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.isAutomatic, _this.isAutomatic) || other.isAutomatic == _this.isAutomatic)&&(identical(other.changedAt, _this.changedAt) || other.changedAt == _this.changedAt)&&(identical(other.baseRevision, _this.baseRevision) || other.baseRevision == _this.baseRevision)&&(identical(other.changeNumber, _this.changeNumber) || other.changeNumber == _this.changeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncChangeModel;
  return Object.hash(runtimeType,_this.kind,_this.key,const DeepCollectionEquality().hash(_this.data),_this.isAutomatic,_this.changedAt,_this.baseRevision,_this.changeNumber);
}

@override
String toString() {
  final _this = this as SyncChangeModel;
  return 'SyncChangeModel(kind: ${_this.kind}, key: ${_this.key}, data: ${_this.data}, isAutomatic: ${_this.isAutomatic}, changedAt: ${_this.changedAt}, baseRevision: ${_this.baseRevision}, changeNumber: ${_this.changeNumber})';
}


}

/// @nodoc
abstract mixin class $SyncChangeModelCopyWith<$Res>  {
  factory $SyncChangeModelCopyWith(SyncChangeModel value, $Res Function(SyncChangeModel) _then) = _$SyncChangeModelCopyWithImpl;
@useResult
$Res call({
 String kind, String key, Map<String, Object?>? data, bool isAutomatic, DateTime changedAt, int baseRevision,@JsonKey(includeToJson: false, includeFromJson: false) int changeNumber
});




}
/// @nodoc
class _$SyncChangeModelCopyWithImpl<$Res>
    implements $SyncChangeModelCopyWith<$Res> {
  _$SyncChangeModelCopyWithImpl(this._self, this._then);

  final SyncChangeModel _self;
  final $Res Function(SyncChangeModel) _then;

/// Create a copy of SyncChangeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? key = null,Object? data = freezed,Object? isAutomatic = null,Object? changedAt = null,Object? baseRevision = null,Object? changeNumber = null,}) {
  return _then(SyncChangeModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>?,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,baseRevision: null == baseRevision ? _self.baseRevision : baseRevision // ignore: cast_nullable_to_non_nullable
as int,changeNumber: null == changeNumber ? _self.changeNumber : changeNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncChangeModel].
extension SyncChangeModelPatterns on SyncChangeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncChangeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncChangeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncChangeModel value)  $default,){
final _that = this;
switch (_that) {
case _SyncChangeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncChangeModel value)?  $default,){
final _that = this;
switch (_that) {
case _SyncChangeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String key,  Map<String, Object?>? data,  bool isAutomatic,  DateTime changedAt,  int baseRevision, @JsonKey(includeToJson: false, includeFromJson: false)  int changeNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncChangeModel() when $default != null:
return $default(_that.kind,_that.key,_that.data,_that.isAutomatic,_that.changedAt,_that.baseRevision,_that.changeNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String key,  Map<String, Object?>? data,  bool isAutomatic,  DateTime changedAt,  int baseRevision, @JsonKey(includeToJson: false, includeFromJson: false)  int changeNumber)  $default,) {final _that = this;
switch (_that) {
case _SyncChangeModel():
return $default(_that.kind,_that.key,_that.data,_that.isAutomatic,_that.changedAt,_that.baseRevision,_that.changeNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String key,  Map<String, Object?>? data,  bool isAutomatic,  DateTime changedAt,  int baseRevision, @JsonKey(includeToJson: false, includeFromJson: false)  int changeNumber)?  $default,) {final _that = this;
switch (_that) {
case _SyncChangeModel() when $default != null:
return $default(_that.kind,_that.key,_that.data,_that.isAutomatic,_that.changedAt,_that.baseRevision,_that.changeNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncChangeModel extends SyncChangeModel {
  const _SyncChangeModel({required this.kind, required this.key, required  Map<String, Object?>? data, required this.isAutomatic, required this.changedAt, required this.baseRevision, @JsonKey(includeToJson: false, includeFromJson: false) this.changeNumber = 0}): _data = data,super._();
  factory _SyncChangeModel.fromJson(Map<String, dynamic> json) => _$SyncChangeModelFromJson(json);

@override final  String kind;
@override final  String key;
 final  Map<String, Object?>? _data;
@override Map<String, Object?>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  bool isAutomatic;
@override final  DateTime changedAt;
@override final  int baseRevision;
/// Its place in the queue on this device.
@override@JsonKey(includeToJson: false, includeFromJson: false) final  int changeNumber;

/// Create a copy of SyncChangeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncChangeModelCopyWith<_SyncChangeModel> get copyWith => __$SyncChangeModelCopyWithImpl<_SyncChangeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncChangeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncChangeModel&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.isAutomatic, isAutomatic) || other.isAutomatic == isAutomatic)&&(identical(other.changedAt, changedAt) || other.changedAt == changedAt)&&(identical(other.baseRevision, baseRevision) || other.baseRevision == baseRevision)&&(identical(other.changeNumber, changeNumber) || other.changeNumber == changeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,key,const DeepCollectionEquality().hash(_data),isAutomatic,changedAt,baseRevision,changeNumber);
}

@override
String toString() {
    return 'SyncChangeModel(kind: $kind, key: $key, data: $data, isAutomatic: $isAutomatic, changedAt: $changedAt, baseRevision: $baseRevision, changeNumber: $changeNumber)';
}


}

/// @nodoc
abstract mixin class _$SyncChangeModelCopyWith<$Res> implements $SyncChangeModelCopyWith<$Res> {
  factory _$SyncChangeModelCopyWith(_SyncChangeModel value, $Res Function(_SyncChangeModel) _then) = __$SyncChangeModelCopyWithImpl;
@override @useResult
$Res call({
 String kind, String key, Map<String, Object?>? data, bool isAutomatic, DateTime changedAt, int baseRevision,@JsonKey(includeToJson: false, includeFromJson: false) int changeNumber
});




}
/// @nodoc
class __$SyncChangeModelCopyWithImpl<$Res>
    implements _$SyncChangeModelCopyWith<$Res> {
  __$SyncChangeModelCopyWithImpl(this._self, this._then);

  final _SyncChangeModel _self;
  final $Res Function(_SyncChangeModel) _then;

/// Create a copy of SyncChangeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? key = null,Object? data = freezed,Object? isAutomatic = null,Object? changedAt = null,Object? baseRevision = null,Object? changeNumber = null,}) {
  return _then(_SyncChangeModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>?,isAutomatic: null == isAutomatic ? _self.isAutomatic : isAutomatic // ignore: cast_nullable_to_non_nullable
as bool,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,baseRevision: null == baseRevision ? _self.baseRevision : baseRevision // ignore: cast_nullable_to_non_nullable
as int,changeNumber: null == changeNumber ? _self.changeNumber : changeNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ChangesPageModel {

 List<SyncedRowModel> get rows; bool get hasMore;/// The latest number of the account.
 int get revision;
/// Create a copy of ChangesPageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesPageModelCopyWith<ChangesPageModel> get copyWith => _$ChangesPageModelCopyWithImpl<ChangesPageModel>(this as ChangesPageModel, _$identity);

  /// Serializes this ChangesPageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangesPageModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesPageModel&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.revision, _this.revision) || other.revision == _this.revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangesPageModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rows),_this.hasMore,_this.revision);
}

@override
String toString() {
  final _this = this as ChangesPageModel;
  return 'ChangesPageModel(rows: ${_this.rows}, hasMore: ${_this.hasMore}, revision: ${_this.revision})';
}


}

/// @nodoc
abstract mixin class $ChangesPageModelCopyWith<$Res>  {
  factory $ChangesPageModelCopyWith(ChangesPageModel value, $Res Function(ChangesPageModel) _then) = _$ChangesPageModelCopyWithImpl;
@useResult
$Res call({
 List<SyncedRowModel> rows, bool hasMore, int revision
});




}
/// @nodoc
class _$ChangesPageModelCopyWithImpl<$Res>
    implements $ChangesPageModelCopyWith<$Res> {
  _$ChangesPageModelCopyWithImpl(this._self, this._then);

  final ChangesPageModel _self;
  final $Res Function(ChangesPageModel) _then;

/// Create a copy of ChangesPageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = null,Object? hasMore = null,Object? revision = null,}) {
  return _then(ChangesPageModel(
rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<SyncedRowModel>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangesPageModel].
extension ChangesPageModelPatterns on ChangesPageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangesPageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangesPageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangesPageModel value)  $default,){
final _that = this;
switch (_that) {
case _ChangesPageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangesPageModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChangesPageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SyncedRowModel> rows,  bool hasMore,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangesPageModel() when $default != null:
return $default(_that.rows,_that.hasMore,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SyncedRowModel> rows,  bool hasMore,  int revision)  $default,) {final _that = this;
switch (_that) {
case _ChangesPageModel():
return $default(_that.rows,_that.hasMore,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SyncedRowModel> rows,  bool hasMore,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _ChangesPageModel() when $default != null:
return $default(_that.rows,_that.hasMore,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangesPageModel implements ChangesPageModel {
  const _ChangesPageModel({required  List<SyncedRowModel> rows, this.hasMore = false, this.revision = 0}): _rows = rows;
  factory _ChangesPageModel.fromJson(Map<String, dynamic> json) => _$ChangesPageModelFromJson(json);

 final  List<SyncedRowModel> _rows;
@override List<SyncedRowModel> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override@JsonKey() final  bool hasMore;
/// The latest number of the account.
@override@JsonKey() final  int revision;

/// Create a copy of ChangesPageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangesPageModelCopyWith<_ChangesPageModel> get copyWith => __$ChangesPageModelCopyWithImpl<_ChangesPageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangesPageModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangesPageModel&&const DeepCollectionEquality().equals(other.rows, _rows)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),hasMore,revision);
}

@override
String toString() {
    return 'ChangesPageModel(rows: $rows, hasMore: $hasMore, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ChangesPageModelCopyWith<$Res> implements $ChangesPageModelCopyWith<$Res> {
  factory _$ChangesPageModelCopyWith(_ChangesPageModel value, $Res Function(_ChangesPageModel) _then) = __$ChangesPageModelCopyWithImpl;
@override @useResult
$Res call({
 List<SyncedRowModel> rows, bool hasMore, int revision
});




}
/// @nodoc
class __$ChangesPageModelCopyWithImpl<$Res>
    implements _$ChangesPageModelCopyWith<$Res> {
  __$ChangesPageModelCopyWithImpl(this._self, this._then);

  final _ChangesPageModel _self;
  final $Res Function(_ChangesPageModel) _then;

/// Create a copy of ChangesPageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = null,Object? hasMore = null,Object? revision = null,}) {
  return _then(_ChangesPageModel(
rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<SyncedRowModel>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

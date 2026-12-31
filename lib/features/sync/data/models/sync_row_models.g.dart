// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_row_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncedRowModel _$SyncedRowModelFromJson(Map<String, dynamic> json) =>
    _SyncedRowModel(
      kind: json['kind'] as String,
      key: json['key'] as String,
      data: json['data'] as Map<String, dynamic>?,
      isAutomatic: json['is_automatic'] as bool,
      changedAt: DateTime.parse(json['changed_at'] as String),
      revision: (json['revision'] as num).toInt(),
    );

Map<String, dynamic> _$SyncedRowModelToJson(_SyncedRowModel instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'key': instance.key,
      'data': instance.data,
      'is_automatic': instance.isAutomatic,
      'changed_at': instance.changedAt.toIso8601String(),
      'revision': instance.revision,
    };

_SyncChangeModel _$SyncChangeModelFromJson(Map<String, dynamic> json) =>
    _SyncChangeModel(
      kind: json['kind'] as String,
      key: json['key'] as String,
      data: json['data'] as Map<String, dynamic>?,
      isAutomatic: json['is_automatic'] as bool,
      changedAt: DateTime.parse(json['changed_at'] as String),
      baseRevision: (json['base_revision'] as num).toInt(),
    );

Map<String, dynamic> _$SyncChangeModelToJson(_SyncChangeModel instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'key': instance.key,
      'data': instance.data,
      'is_automatic': instance.isAutomatic,
      'changed_at': instance.changedAt.toIso8601String(),
      'base_revision': instance.baseRevision,
    };

_ChangesPageModel _$ChangesPageModelFromJson(Map<String, dynamic> json) =>
    _ChangesPageModel(
      rows: (json['rows'] as List<dynamic>)
          .map((e) => SyncedRowModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['has_more'] as bool? ?? false,
      revision: (json['revision'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ChangesPageModelToJson(_ChangesPageModel instance) =>
    <String, dynamic>{
      'rows': instance.rows,
      'has_more': instance.hasMore,
      'revision': instance.revision,
    };

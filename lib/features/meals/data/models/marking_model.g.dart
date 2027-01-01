// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marking_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MarkingModel _$MarkingModelFromJson(Map<String, dynamic> json) =>
    _MarkingModel(
      isAutomatic: json['is_automatic'] as bool,
      autoDelay: (json['auto_delay'] as num).toInt(),
      notifies: json['notifies'] as bool,
    );

Map<String, dynamic> _$MarkingModelToJson(_MarkingModel instance) =>
    <String, dynamic>{
      'is_automatic': instance.isAutomatic,
      'auto_delay': instance.autoDelay,
      'notifies': instance.notifies,
    };

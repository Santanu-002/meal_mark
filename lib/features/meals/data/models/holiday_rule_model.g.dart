// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday_rule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HolidayRuleModel _$HolidayRuleModelFromJson(Map<String, dynamic> json) =>
    _HolidayRuleModel(
      id: json['id'] as String,
      dates: HolidayDatesModel.fromJson(json['dates'] as Map<String, dynamic>),
      mealId: json['meal_id'] as String?,
      vendorId: json['vendor_id'] as String?,
      minute: (json['minute'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HolidayRuleModelToJson(_HolidayRuleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dates': instance.dates,
      'meal_id': instance.mealId,
      'vendor_id': instance.vendorId,
      'minute': instance.minute,
    };

_Range _$RangeFromJson(Map<String, dynamic> json) => _Range(
  from: DateTime.parse(json['from'] as String),
  to: json['to'] == null ? null : DateTime.parse(json['to'] as String),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$RangeToJson(_Range instance) => <String, dynamic>{
  'from': instance.from.toIso8601String(),
  'to': instance.to?.toIso8601String(),
  'runtimeType': instance.$type,
};

_Monthly _$MonthlyFromJson(Map<String, dynamic> json) => _Monthly(
  weekday: (json['weekday'] as num).toInt(),
  weeks: (json['weeks'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toSet(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$MonthlyToJson(_Monthly instance) => <String, dynamic>{
  'weekday': instance.weekday,
  'weeks': instance.weeks.toList(),
  'runtimeType': instance.$type,
};

_Alternate _$AlternateFromJson(Map<String, dynamic> json) => _Alternate(
  from: DateTime.parse(json['from'] as String),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$AlternateToJson(_Alternate instance) =>
    <String, dynamic>{
      'from': instance.from.toIso8601String(),
      'runtimeType': instance.$type,
    };

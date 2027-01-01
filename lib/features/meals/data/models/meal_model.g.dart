// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MealModel _$MealModelFromJson(Map<String, dynamic> json) => _MealModel(
  id: json['id'] as String,
  name: json['name'] as String,
  icon: $enumDecode(_$MealIconEnumMap, json['icon']),
  startsOn: DateTime.parse(json['starts_on'] as String),
  halfPlates: (json['half_plates'] as num).toInt(),
  isBlankNotTaken: json['is_blank_not_taken'] as bool,
  days: (json['days'] as List<dynamic>)
      .map((e) => MealDayModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  color: $enumDecodeNullable(_$LabelColorEnumMap, json['color']),
);

Map<String, dynamic> _$MealModelToJson(_MealModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': _$MealIconEnumMap[instance.icon]!,
      'starts_on': instance.startsOn.toIso8601String(),
      'half_plates': instance.halfPlates,
      'is_blank_not_taken': instance.isBlankNotTaken,
      'days': instance.days,
      'color': _$LabelColorEnumMap[instance.color],
    };

const _$MealIconEnumMap = {
  MealIcon.breakfast: 'breakfast',
  MealIcon.lunch: 'lunch',
  MealIcon.snacks: 'snacks',
  MealIcon.dinner: 'dinner',
  MealIcon.drink: 'drink',
  MealIcon.fruit: 'fruit',
};

const _$LabelColorEnumMap = {
  LabelColor.orange: 'orange',
  LabelColor.green: 'green',
  LabelColor.blue: 'blue',
  LabelColor.purple: 'purple',
  LabelColor.pink: 'pink',
  LabelColor.teal: 'teal',
  LabelColor.amber: 'amber',
  LabelColor.brown: 'brown',
};

_MealDayModel _$MealDayModelFromJson(Map<String, dynamic> json) =>
    _MealDayModel(
      isOff: json['is_off'] as bool,
      vendorId: json['vendor_id'] as String?,
      minute: (json['minute'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MealDayModelToJson(_MealDayModel instance) =>
    <String, dynamic>{
      'is_off': instance.isOff,
      'vendor_id': instance.vendorId,
      'minute': instance.minute,
    };

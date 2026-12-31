// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MealSettingsModel _$MealSettingsModelFromJson(Map<String, dynamic> json) =>
    _MealSettingsModel(
      view: $enumDecode(_$CalendarViewEnumMap, json['view']),
      colors: $enumDecode(_$CalendarColorsEnumMap, json['colors']),
      hasChosenMarking: json['has_chosen_marking'] as bool,
      hasChosenPayments: json['has_chosen_payments'] as bool? ?? false,
      hasDeclinedNotifications:
          json['has_declined_notifications'] as bool? ?? false,
    );

Map<String, dynamic> _$MealSettingsModelToJson(_MealSettingsModel instance) =>
    <String, dynamic>{
      'view': _$CalendarViewEnumMap[instance.view]!,
      'colors': _$CalendarColorsEnumMap[instance.colors]!,
      'has_chosen_marking': instance.hasChosenMarking,
      'has_chosen_payments': instance.hasChosenPayments,
      'has_declined_notifications': instance.hasDeclinedNotifications,
    };

const _$CalendarViewEnumMap = {
  CalendarView.month: 'month',
  CalendarView.week: 'week',
};

const _$CalendarColorsEnumMap = {
  CalendarColors.vendor: 'vendor',
  CalendarColors.meal: 'meal',
};

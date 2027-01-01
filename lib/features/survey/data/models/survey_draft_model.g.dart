// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'survey_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SurveyDraftModel _$SurveyDraftModelFromJson(Map<String, dynamic> json) =>
    _SurveyDraftModel(
      step: $enumDecode(
        _$SurveyStepEnumMap,
        json['step'],
        unknownValue: SurveyStep.marking,
      ),
      meals: (json['meals'] as List<dynamic>)
          .map((e) => MealModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      vendors: (json['vendors'] as List<dynamic>)
          .map((e) => VendorModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      asksName: json['asks_name'] as bool? ?? false,
      syncs: json['syncs'] as bool? ?? true,
      isAutomatic: json['is_automatic'] as bool? ?? true,
      autoDelay: (json['auto_delay'] as num?)?.toInt() ?? Meal.usualAutoDelay,
      notifiesWhenMarked: json['notifies_when_marked'] as bool? ?? false,
      marksAlike: json['marks_alike'] as bool? ?? true,
      markings:
          (json['markings'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, MarkingModel.fromJson(e as Map<String, dynamic>)),
          ) ??
          const {},
      rules:
          (json['rules'] as List<dynamic>?)
              ?.map((e) => HolidayRuleModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      tracksPayments: json['tracks_payments'] as bool?,
      payments:
          (json['payments'] as List<dynamic>?)
              ?.map(
                (e) => PaymentSetupModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SurveyDraftModelToJson(_SurveyDraftModel instance) =>
    <String, dynamic>{
      'step': _$SurveyStepEnumMap[instance.step]!,
      'meals': instance.meals,
      'vendors': instance.vendors,
      'asks_name': instance.asksName,
      'syncs': instance.syncs,
      'is_automatic': instance.isAutomatic,
      'auto_delay': instance.autoDelay,
      'notifies_when_marked': instance.notifiesWhenMarked,
      'marks_alike': instance.marksAlike,
      'markings': instance.markings,
      'rules': instance.rules,
      'tracks_payments': instance.tracksPayments,
      'payments': instance.payments,
    };

const _$SurveyStepEnumMap = {
  SurveyStep.name: 'name',
  SurveyStep.meals: 'meals',
  SurveyStep.vendors: 'vendors',
  SurveyStep.payments: 'payments',
  SurveyStep.marking: 'marking',
  SurveyStep.daysOff: 'daysOff',
  SurveyStep.sync: 'sync',
};

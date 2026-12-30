// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'survey_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SurveyDraftModel _$SurveyDraftModelFromJson(Map<String, dynamic> json) =>
    _SurveyDraftModel(
      step: $enumDecode(_$SurveyStepEnumMap, json['step']),
      meals: (json['meals'] as List<dynamic>)
          .map((e) => MealModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      vendors: (json['vendors'] as List<dynamic>)
          .map((e) => VendorModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SurveyDraftModelToJson(_SurveyDraftModel instance) =>
    <String, dynamic>{
      'step': _$SurveyStepEnumMap[instance.step]!,
      'meals': instance.meals,
      'vendors': instance.vendors,
    };

const _$SurveyStepEnumMap = {
  SurveyStep.meals: 'meals',
  SurveyStep.vendors: 'vendors',
};

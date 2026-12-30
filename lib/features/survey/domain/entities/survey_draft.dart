import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

part 'survey_draft.freezed.dart';

/// The survey's questions, in order.
enum SurveyStep { meals, vendors }

/// The answers so far.
@freezed
abstract class SurveyDraft with _$SurveyDraft {
  const factory SurveyDraft({
    @Default(SurveyStep.meals) SurveyStep step,
    @Default([]) List<Meal> meals,
    @Default([]) List<Vendor> vendors,
  }) = _SurveyDraft;
}

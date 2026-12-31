import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

part 'survey_draft.freezed.dart';

/// The survey's questions, in order.
enum SurveyStep {
  name,
  meals,
  vendors,
  marking,

  /// Only for automatic marking.
  daysOff,
}

/// The answers so far.
@freezed
abstract class SurveyDraft with _$SurveyDraft {
  const factory SurveyDraft({
    @Default(SurveyStep.meals) SurveyStep step,

    /// Not for an account that has a name already.
    @Default(false) bool asksName,
    @Default(true) bool isAutomatic,
    @Default(Meal.usualAutoDelay) int autoDelay,
    @Default([]) List<Meal> meals,
    @Default([]) List<Vendor> vendors,
    @Default([]) List<HolidayRule> rules,
  }) = _SurveyDraft;

  const SurveyDraft._();

  /// The questions that apply to the answers so far.
  List<SurveyStep> get steps => [
    if (asksName) SurveyStep.name,
    SurveyStep.meals,
    SurveyStep.vendors,
    SurveyStep.marking,
    if (isAutomatic) SurveyStep.daysOff,
  ];

  bool get isFirstStep => step == steps.first;

  bool get isLastStep => step == steps.last;
}

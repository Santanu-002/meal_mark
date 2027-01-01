import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';

part 'survey_draft.freezed.dart';

/// The survey's questions, in order.
enum SurveyStep {
  name,
  meals,
  vendors,

  /// Only with a vendor.
  payments,
  marking,

  /// Only if the app marks meals: automatically, or past ones that were paid.
  daysOff,

  /// Only with an account.
  sync,
}

/// The answers so far.
@freezed
abstract class SurveyDraft with _$SurveyDraft {
  const factory SurveyDraft({
    @Default(SurveyStep.meals) SurveyStep step,

    /// Not for an account that has a name already.
    @Default(false) bool asksName,

    /// Not for a guest. Never saved, as it depends on whose draft it is.
    @Default(false) bool asksSync,
    @Default(true) bool syncs,
    @Default(true) bool isAutomatic,
    @Default(Meal.usualAutoDelay) int autoDelay,
    @Default(false) bool notifiesWhenMarked,

    /// Whether [marking] is for all meals, or only for those not in [markings].
    @Default(true) bool marksAlike,

    /// By meal ID.
    @Default({}) Map<String, Marking> markings,
    @Default([]) List<Meal> meals,
    @Default([]) List<Vendor> vendors,
    @Default(true) bool tracksPayments,

    /// Of the vendors that are set up.
    @Default([]) List<PaymentSetup> payments,
    @Default([]) List<HolidayRule> rules,
  }) = _SurveyDraft;

  const SurveyDraft._();

  /// The questions that apply to the answers so far.
  List<SurveyStep> get steps => [
    if (asksName) SurveyStep.name,
    SurveyStep.meals,
    SurveyStep.vendors,
    if (vendors.isNotEmpty) SurveyStep.payments,
    SurveyStep.marking,
    if (marksAutomatically || marksPast) SurveyStep.daysOff,
    if (asksSync) SurveyStep.sync,
  ];

  Marking get marking => Marking(
    isAutomatic: isAutomatic,
    autoDelay: autoDelay,
    notifies: notifiesWhenMarked,
  );

  bool get asksMarksAlike => isAutomatic && meals.length > 1;

  bool get marksSeparately => asksMarksAlike && !marksAlike;

  Marking markingOf(Meal meal) =>
      marksSeparately ? markings[meal.id] ?? marking : marking;

  /// Whether any meal is marked automatically.
  bool get marksAutomatically => marksSeparately
      ? meals.any((meal) => markingOf(meal).isAutomatic)
      : isAutomatic;

  bool get marksPast =>
      tracksPayments && payments.any((setup) => setup.paysForPast);

  /// Whether to offer notifications before going on, as they are off.
  bool get offersToNotify =>
      step == SurveyStep.marking &&
      marksAutomatically &&
      !meals.map(markingOf).any((marking) => marking.tells);

  bool get isFirstStep => step == steps.first;

  bool get isLastStep => step == steps.last;
}

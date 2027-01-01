import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/data/models/holiday_rule_model.dart';
import 'package:meal_mark/features/meals/data/models/marking_model.dart';
import 'package:meal_mark/features/meals/data/models/meal_model.dart';
import 'package:meal_mark/features/meals/data/models/vendor_model.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/payments/data/models/payment_setup_model.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

part 'survey_draft_model.freezed.dart';
part 'survey_draft_model.g.dart';

/// A [SurveyDraft] as it is saved on the device.
@freezed
abstract class SurveyDraftModel with _$SurveyDraftModel {
  const factory SurveyDraftModel({
    // An earlier version had one more step, after all of these.
    // ignore: invalid_annotation_target
    @JsonKey(unknownEnumValue: SurveyStep.marking) required SurveyStep step,
    required List<MealModel> meals,
    required List<VendorModel> vendors,
    // Drafts of earlier versions have none of these.
    @Default(false) bool asksName,
    @Default(true) bool syncs,
    @Default(true) bool isAutomatic,
    @Default(Meal.usualAutoDelay) int autoDelay,
    @Default(false) bool notifiesWhenMarked,
    @Default(true) bool marksAlike,
    @Default({}) Map<String, MarkingModel> markings,
    @Default([]) List<HolidayRuleModel> rules,
    bool? tracksPayments,
    @Default([]) List<PaymentSetupModel> payments,
  }) = _SurveyDraftModel;

  factory SurveyDraftModel.fromJson(Json json) =>
      _$SurveyDraftModelFromJson(json);

  factory SurveyDraftModel.fromEntity(SurveyDraft draft) => SurveyDraftModel(
    step: draft.step,
    meals: draft.meals.map(MealModel.fromEntity).toList(),
    vendors: draft.vendors.map(VendorModel.fromEntity).toList(),
    asksName: draft.asksName,
    syncs: draft.syncs,
    isAutomatic: draft.isAutomatic,
    autoDelay: draft.autoDelay,
    notifiesWhenMarked: draft.notifiesWhenMarked,
    marksAlike: draft.marksAlike,
    markings: {
      for (final MapEntry(key: mealId, :value) in draft.markings.entries)
        mealId: MarkingModel.fromEntity(value),
    },
    rules: draft.rules.map(HolidayRuleModel.fromEntity).toList(),
    tracksPayments: draft.tracksPayments,
    payments: draft.payments.map(PaymentSetupModel.fromEntity).toList(),
  );

  const SurveyDraftModel._();

  SurveyDraft toEntity() => SurveyDraft(
    step: _hasPassedPayments ? SurveyStep.payments : step,
    meals: meals.map((meal) => meal.toEntity()).toList(),
    vendors: vendors.map((vendor) => vendor.toEntity()).toList(),
    asksName: asksName,
    syncs: syncs,
    isAutomatic: isAutomatic,
    autoDelay: autoDelay,
    notifiesWhenMarked: notifiesWhenMarked,
    marksAlike: marksAlike,
    markings: {
      for (final MapEntry(key: mealId, :value) in markings.entries)
        mealId: value.toEntity(),
    },
    rules: rules.map((rule) => rule.toEntity()).toList(),
    tracksPayments: tracksPayments ?? true,
    payments: payments.map((setup) => setup.toEntity()).toList(),
  );

  /// Whether the draft is past the question about payments without having asked
  /// it, because it is older.
  bool get _hasPassedPayments =>
      tracksPayments == null &&
      vendors.isNotEmpty &&
      step.index > SurveyStep.payments.index;
}

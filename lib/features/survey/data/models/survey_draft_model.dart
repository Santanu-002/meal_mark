import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/data/models/meal_model.dart';
import 'package:meal_mark/features/meals/data/models/vendor_model.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

part 'survey_draft_model.freezed.dart';
part 'survey_draft_model.g.dart';

/// A [SurveyDraft] as it is saved on the device.
@freezed
abstract class SurveyDraftModel with _$SurveyDraftModel {
  const factory SurveyDraftModel({
    required SurveyStep step,
    required List<MealModel> meals,
    required List<VendorModel> vendors,
  }) = _SurveyDraftModel;

  factory SurveyDraftModel.fromJson(Json json) =>
      _$SurveyDraftModelFromJson(json);

  factory SurveyDraftModel.fromEntity(SurveyDraft draft) => SurveyDraftModel(
    step: draft.step,
    meals: draft.meals.map(MealModel.fromEntity).toList(),
    vendors: draft.vendors.map(VendorModel.fromEntity).toList(),
  );

  const SurveyDraftModel._();

  SurveyDraft toEntity() => SurveyDraft(
    step: step,
    meals: meals.map((meal) => meal.toEntity()).toList(),
    vendors: vendors.map((vendor) => vendor.toEntity()).toList(),
  );
}

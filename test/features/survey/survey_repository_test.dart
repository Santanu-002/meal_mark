import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/survey/data/datasources/survey_local_datasource.dart';
import 'package:meal_mark/features/survey/data/repositories/survey_repository_impl.dart';
import 'package:meal_mark/features/survey/data/models/survey_draft_model.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

void main() {
  final draft = SurveyDraft(
    step: SurveyStep.vendors,
    meals: [
      Meal(
        id: 'lunch',
        name: 'Lunch',
        icon: MealIcon.lunch,
        startsOn: DateTime.utc(2026, 12, 30),
        halfPlates: 3,
      ).withVendor('sharma'),
    ],
    vendors: const [
      Vendor(id: 'sharma', name: 'Sharma', color: VendorColor.teal),
    ],
  );

  Future<SurveyRepositoryImpl> build([
    Map<String, Object> saved = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(saved);
    final preferences = AppPreferences(await SharedPreferences.getInstance());
    return SurveyRepositoryImpl(SurveyLocalDataSource(preferences));
  }

  test('keeps a draft per owner until it is removed', () async {
    final repository = await build();
    await repository.saveDraft('1', draft);

    expect(repository.getDraft('1'), draft);
    expect(repository.getDraft('2'), isNull);

    await repository.removeDraft('1');
    expect(repository.getDraft('1'), isNull);
  });

  test('asks how to mark if an earlier version did not', () async {
    final json = SurveyDraftModel.fromEntity(draft).toJson()
      ..remove('is_automatic');
    final repository = await build({'survey_draft_1': jsonEncode(json)});

    final resumed = repository.getDraft('1')!;
    expect(resumed.step, SurveyStep.marking);
    expect(resumed.meals.map((meal) => meal.id), [
      for (final meal in draft.meals) meal.id,
    ]);
    expect(resumed.vendors, draft.vendors);
  });

  test('starts again when a draft cannot be read', () async {
    final repository = await build({'survey_draft_1': '{"step": "gone"}'});

    expect(repository.getDraft('1'), isNull);
  });
}

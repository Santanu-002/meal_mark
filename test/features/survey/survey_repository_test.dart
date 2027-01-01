import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/survey/data/datasources/survey_local_datasource.dart';
import 'package:meal_mark/features/survey/data/models/survey_draft_model.dart';
import 'package:meal_mark/features/survey/data/repositories/survey_repository_impl.dart';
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
      Vendor(id: 'sharma', name: 'Sharma', color: LabelColor.teal),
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

  test('keeps the answers from a step that is gone', () async {
    final json = SurveyDraftModel.fromEntity(draft).toJson()
      ..['step'] = 'review';
    final repository = await build({'survey_draft_1': jsonEncode(json)});

    final resumed = repository.getDraft('1')!;
    expect(resumed, draft.copyWith(step: SurveyStep.marking));
  });

  test('asks a draft from before the question about payments', () async {
    final json = SurveyDraftModel.fromEntity(
      draft.copyWith(step: SurveyStep.daysOff),
    ).toJson()..remove('tracks_payments');
    final repository = await build({'survey_draft_1': jsonEncode(json)});

    expect(repository.getDraft('1')!.step, SurveyStep.payments);
  });

  test('does not notify by a draft from before that question', () async {
    final json = SurveyDraftModel.fromEntity(
      draft.copyWith(notifiesWhenMarked: true),
    ).toJson();
    final repository = await build({
      'survey_draft_1': jsonEncode(json),
      'survey_draft_2': jsonEncode(json..remove('notifies_when_marked')),
    });

    expect(repository.getDraft('1')!.notifiesWhenMarked, isTrue);
    expect(repository.getDraft('2')!.notifiesWhenMarked, isFalse);
  });

  test('keeps the color of a meal, which older drafts do not have', () async {
    final meal = draft.meals.first.copyWith(color: LabelColor.pink);
    final json = SurveyDraftModel.fromEntity(draft.copyWith(meals: [meal]))
        .toJson();
    final saved = jsonEncode(json);
    final older = jsonDecode(saved) as Map<String, Object?>;
    ((older['meals']! as List).single as Map).remove('color');
    final repository = await build({
      'survey_draft_1': saved,
      'survey_draft_2': jsonEncode(older),
    });

    expect(repository.getDraft('1')!.meals.single.color, LabelColor.pink);
    expect(repository.getDraft('2')!.meals.single.color, isNull);
  });

  test('syncs by a draft from before that question', () async {
    final json = SurveyDraftModel.fromEntity(draft).toJson()..remove('syncs');
    final repository = await build({'survey_draft_1': jsonEncode(json)});

    expect(repository.getDraft('1')!.syncs, isTrue);
  });

  test(
    'keeps how each meal is marked, and marks an older draft alike',
    () async {
      final separate = draft.copyWith(
        marksAlike: false,
        markings: const {
          'lunch': Marking(isAutomatic: true, autoDelay: 60, notifies: true),
          'dinner': Marking(isAutomatic: false),
        },
      );
      final json = SurveyDraftModel.fromEntity(separate).toJson();
      final repository = await build({
        'survey_draft_1': jsonEncode(json),
        'survey_draft_2': jsonEncode(
          json
            ..remove('marks_alike')
            ..remove('markings'),
        ),
      });

      expect(repository.getDraft('1'), separate);
      expect(repository.getDraft('2'), draft);
    },
  );

  test('starts again when a draft cannot be read', () async {
    final repository = await build({'survey_draft_1': '{"step": "gone"}'});

    expect(repository.getDraft('1'), isNull);
  });
}

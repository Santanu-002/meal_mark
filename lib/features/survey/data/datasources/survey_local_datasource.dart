import 'dart:convert';
import 'dart:developer';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/survey/data/models/survey_draft_model.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

class SurveyLocalDataSource {
  const SurveyLocalDataSource(this._preferences);

  final AppPreferences _preferences;

  /// Null if there is none, or another version of the app saved it differently.
  SurveyDraft? getDraft(String ownerId) {
    final draft = _preferences.surveyDraft(ownerId);
    if (draft == null) return null;
    try {
      return SurveyDraftModel.fromJson(jsonDecode(draft) as Json).toEntity();
    } catch (error, stackTrace) {
      log('Unreadable draft', error: error, stackTrace: stackTrace);
      return null;
    }
  }

  Future<void> saveDraft(String ownerId, SurveyDraft draft) => _preferences
      .setSurveyDraft(ownerId, jsonEncode(SurveyDraftModel.fromEntity(draft)));

  Future<void> removeDraft(String ownerId) =>
      _preferences.removeSurveyDraft(ownerId);
}

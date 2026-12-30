import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';

/// Keeps an unfinished survey on this device, so closing the app loses nothing.
abstract interface class SurveyRepository {
  /// Null if there is none, or it can no longer be read.
  SurveyDraft? getDraft(String ownerId);

  Future<void> saveDraft(String ownerId, SurveyDraft draft);

  Future<void> removeDraft(String ownerId);
}

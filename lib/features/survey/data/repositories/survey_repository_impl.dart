import 'package:meal_mark/features/survey/data/datasources/survey_local_datasource.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/domain/repositories/survey_repository.dart';

class SurveyRepositoryImpl implements SurveyRepository {
  const SurveyRepositoryImpl(this._local);

  final SurveyLocalDataSource _local;

  @override
  SurveyDraft? getDraft(String ownerId) => _local.getDraft(ownerId);

  @override
  Future<void> saveDraft(String ownerId, SurveyDraft draft) =>
      _local.saveDraft(ownerId, draft);

  @override
  Future<void> removeDraft(String ownerId) => _local.removeDraft(ownerId);
}

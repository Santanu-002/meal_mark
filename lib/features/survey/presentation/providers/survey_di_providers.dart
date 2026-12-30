import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/features/survey/data/datasources/survey_local_datasource.dart';
import 'package:meal_mark/features/survey/data/repositories/survey_repository_impl.dart';
import 'package:meal_mark/features/survey/domain/repositories/survey_repository.dart';

final surveyRepositoryProvider = Provider<SurveyRepository>(
  (ref) => SurveyRepositoryImpl(
    SurveyLocalDataSource(ref.watch(appPreferencesProvider)),
  ),
);

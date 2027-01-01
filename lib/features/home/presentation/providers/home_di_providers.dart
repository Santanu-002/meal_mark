import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/features/home/data/datasources/settings_local_datasource.dart';
import 'package:meal_mark/features/home/data/repositories/settings_repository_impl.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';

final settingsLocalDataSourceProvider = Provider<SettingsLocalDataSource>(
  (ref) => SettingsLocalDataSource(
    ref.watch(appPreferencesProvider),
    ref.watch(packageInfoLoaderProvider),
    ref.watch(linkOpenerProvider),
  ),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepositoryImpl(ref.watch(settingsLocalDataSourceProvider)),
);

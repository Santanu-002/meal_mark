import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/di/database_providers.dart';
import 'package:meal_mark/core/di/network_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_job_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_rows_local_datasource.dart';
import 'package:meal_mark/features/sync/data/repositories/sync_job_repository_impl.dart';
import 'package:meal_mark/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_job_repository.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_repository.dart';

final syncRemoteDataSourceProvider = Provider<SyncRemoteDataSource>(
  (ref) => SyncRemoteDataSource(
    ref.watch(dioProvider),
    formatVersion: ref.watch(syncTableDbServiceProvider).version,
  ),
);

final syncAccountLocalDataSourceProvider = Provider<SyncAccountLocalDataSource>(
  (ref) => SyncAccountLocalDataSource(
    ref.watch(syncAccountDbServiceProvider),
    ref.watch(syncRunDbServiceProvider),
    ref.watch(syncQueueDbServiceProvider),
    ref.watch(appPreferencesProvider),
  ),
);

final syncRowsLocalDataSourceProvider = Provider<SyncRowsLocalDataSource>(
  (ref) => SyncRowsLocalDataSource(
    ref.watch(syncTableDbServiceProvider),
    ref.watch(syncQueueDbServiceProvider),
    ref.watch(syncAccountDbServiceProvider),
  ),
);

final syncRepositoryProvider = Provider<SyncRepository>(
  (ref) => SyncRepositoryImpl(
    ref.watch(syncRemoteDataSourceProvider),
    ref.watch(syncAccountLocalDataSourceProvider),
    ref.watch(syncRowsLocalDataSourceProvider),
    ref.watch(markRepositoryProvider),
    ref.watch(guestMealsRepositoryProvider),
  ),
);

final syncJobRepositoryProvider = Provider<SyncJobRepository>(
  (ref) => SyncJobRepositoryImpl(
    SyncJobLocalDataSource(ref.watch(backgroundServiceProvider)),
  ),
);

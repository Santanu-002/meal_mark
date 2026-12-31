import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_job_local_datasource.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_job_repository.dart';

class SyncJobRepositoryImpl implements SyncJobRepository {
  const SyncJobRepositoryImpl(this._local);

  final SyncJobLocalDataSource _local;

  @override
  Stream<void Function(bool isDone)> get requests => _local.requests;

  @override
  Future<Result<Unit>> book(DateTime? at, {bool isRunning = false}) =>
      runCatchingUnit(
        () => at == null
            ? _local.cancel()
            : _local.book(at, isRunning: isRunning),
      );
}

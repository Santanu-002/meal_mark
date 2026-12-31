import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/sync_rules.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_status_provider.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_worker.dart';

/// While it is listened to, the phone has a job booked for whatever the app
/// would leave behind if it was closed now.
final syncJobProvider = Provider<void>((ref) {
  final jobs = ref.watch(syncJobRepositoryProvider);
  final requests = jobs.requests.listen((answer) async {
    answer(await ref.read(syncWorkerProvider.notifier).syncForJob());
  });
  ref
    ..onDispose(requests.cancel)
    ..listen(
      syncStatusProvider.select(
        (status) => (isKnown: !status.isLoading, at: nextJobAt(status.value)),
      ),
      (_, next) {
        // The booked job stays until it is clear that it is not needed.
        if (next.isKnown) unawaited(jobs.book(next.at));
      },
      fireImmediately: true,
    );
});

/// Does the job without the app. False if it has to be tried again later.
final backgroundSyncProvider = FutureProvider.autoDispose<bool>((ref) async {
  final session = ref.read(sessionProvider);
  if (session is! SignedIn) return true;

  final repository = ref.read(syncRepositoryProvider);
  final result = await repository.sync(
    session.userId,
    SyncCause.background,
    askedAt: DateTime.now(),
    attempt: 1,
    cancelled: Completer<void>().future,
  );
  if (result.isLeft()) return !result.isTemporaryFailure;

  final status = await repository.watchStatus(session.userId).first;
  if (nextJobAt(status) case final next?) {
    await ref.read(syncJobRepositoryProvider).book(next, isRunning: true);
  }
  return true;
});

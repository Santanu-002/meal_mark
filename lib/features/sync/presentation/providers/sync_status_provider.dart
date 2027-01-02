import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_di_providers.dart';

/// Null for a guest, and for someone who was never asked.
final syncStatusProvider = StreamProvider<SyncStatus?>(
  (ref) => switch (ref.watch(sessionProvider)) {
    SignedIn(:final userId) =>
      ref.watch(syncRepositoryProvider).watchStatus(userId),
    _ => Stream.value(null),
  },
);

/// The latest syncs, newest first.
final syncRunsProvider = StreamProvider.autoDispose<List<SyncRun>>(
  (ref) => switch (ref.watch(sessionProvider)) {
    SignedIn(:final userId) =>
      ref.watch(syncRepositoryProvider).watchRuns(userId),
    _ => Stream.value(const []),
  },
);

/// Whether to ask someone with meals who has not said yet if they should sync.
final offersSyncProvider = Provider<bool>(
  (ref) =>
      ref.watch(sessionProvider) is SignedIn &&
      ref.watch(activeMealsProvider).isNotEmpty &&
      switch (ref.watch(syncStatusProvider)) {
        AsyncData(:final value) => value == null,
        _ => false,
      },
);

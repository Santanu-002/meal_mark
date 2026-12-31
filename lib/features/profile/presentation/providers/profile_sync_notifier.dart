import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';

final profileSyncProvider = AsyncNotifierProvider<ProfileSyncNotifier, void>(
  ProfileSyncNotifier.new,
);

/// Syncs the profile each time it is built: on sign-in, on returning to
/// the app and after the name changes.
class ProfileSyncNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    final session = ref.watch(sessionProvider);
    if (session is! SignedIn) return;

    final lifecycle = AppLifecycleListener(onShow: ref.invalidateSelf);
    ref.onDispose(lifecycle.dispose);
    final cancelled = Completer<void>();
    ref.onDispose(cancelled.complete);

    final result = await ref
        .watch(profileRepositoryProvider)
        .sync(session.userId, cancelled: cancelled.future);
    result.orThrow;
  }

  Future<void> saveName(String name) async {
    final ownerId = ref.read(ownerIdProvider)!;
    await ref.read(profileRepositoryProvider).saveName(ownerId, name);
    ref.invalidateSelf();
  }

  /// Lets the account go on with the name from before signing in. With
  /// [replaces], even if it has one.
  Future<void> moveFromGuest({required bool replaces}) async {
    final session = ref.read(sessionProvider);
    if (session is! SignedIn) return;
    final hasMoved = await ref
        .read(profileRepositoryProvider)
        .moveGuestName(session.userId, replaces: replaces);
    if (hasMoved && ref.mounted) ref.invalidateSelf();
  }

  Future<void> copyToGuest() async {
    final ownerId = ref.read(ownerIdProvider);
    if (ownerId == null || ownerId == Guest.id) return;
    await ref.read(profileRepositoryProvider).copyToGuest(ownerId);
  }
}

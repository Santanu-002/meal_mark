import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Gives the guest's name and picture to the account they sign in to, once they
/// have settled on it. Until then they may still go back or choose another one,
/// which must neither lose anything here nor change the wrong account. What is on
/// this device comes first, unless they chose the backup of the account.
final guestProfileTriggerProvider = Provider<void>((ref) {
  ref.listen(_settledAccountProvider, (_, userId) {
    if (userId == null) return;
    final name = ref.read(profileSyncProvider.notifier);
    final picture = ref.read(pictureSyncProvider.notifier);
    unawaited(name.moveFromGuest(replaces: true));
    unawaited(picture.moveFromGuest(replaces: true));
  }, fireImmediately: true);
});

/// The account that is ready on this device, with no meals left to choose
/// between. What was known about the session before does not count.
final _settledAccountProvider = Provider<String?>((ref) {
  final session = ref.watch(sessionProvider);
  if (session is! SignedIn) return null;
  return switch ((
    ref.watch(accountOpenerProvider),
    ref.watch(hasGuestMealsProvider),
  )) {
    (AsyncData(isLoading: false), AsyncData(value: false, isLoading: false)) =>
      session.userId,
    _ => null,
  };
});

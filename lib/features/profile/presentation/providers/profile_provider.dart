import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_sync_notifier.dart';

/// The signed-in user's profile on this device. Null for everyone else, and
/// until the first sync. Keeps syncing while in use.
final profileProvider = StreamProvider<Profile?>((ref) {
  final session = ref.watch(sessionProvider);
  if (session is! SignedIn) return Stream.value(null);

  ref.listen(profileSyncProvider, (_, _) {});
  return ref.watch(profileRepositoryProvider).watch(session.userId);
});

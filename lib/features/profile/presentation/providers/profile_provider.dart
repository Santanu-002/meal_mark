import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_sync_notifier.dart';

/// The profile on this device of whoever uses the app. Null when signed out,
/// for an account until its first sync, and for a guest until they give a name.
/// An account keeps syncing while this is in use.
final profileProvider = StreamProvider<Profile?>((ref) {
  final session = ref.watch(sessionProvider);
  final ownerId = session.ownerId;
  if (ownerId == null) return Stream.value(null);

  if (session is SignedIn) ref.listen(profileSyncProvider, (_, _) {});
  return ref.watch(profileRepositoryProvider).watch(ownerId);
});

/// Whether an account is still to load its profile for the first time.
final needsProfileProvider = Provider<bool>(
  (ref) =>
      ref.watch(sessionProvider) is SignedIn &&
      ref.watch(profileProvider).value == null,
);

/// What to fill in when asking for a name: the current one, then the one given
/// as a guest, then the one from Google.
final suggestedNameProvider = FutureProvider.autoDispose<String?>((ref) async {
  // Only read, so that saving the name does not ask for it again.
  final profile = await ref.read(profileProvider.future);
  if (profile?.displayName case final name?) return name;

  final session = ref.read(sessionProvider);
  if (session is! SignedIn) return null;
  final guest = await ref.read(profileRepositoryProvider).watch(Guest.id).first;
  return guest?.displayName ?? session.googleName;
});

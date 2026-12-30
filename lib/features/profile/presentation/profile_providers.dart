import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_mark/core/di/providers.dart';
import 'package:meal_mark/features/profile/data/api_profile_repository.dart';
import 'package:meal_mark/features/profile/domain/profile.dart';
import 'package:meal_mark/features/profile/domain/profile_repository.dart';

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ApiProfileRepository(ref.watch(apiClientProvider)),
);

/// Disposed on sign-out, so the next user never sees the previous profile.
final profileProvider = FutureProvider.autoDispose<Profile>(
  (ref) => ref.watch(profileRepositoryProvider).getProfile(),
);

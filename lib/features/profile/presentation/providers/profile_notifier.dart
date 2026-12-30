import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';

/// The profile of the user with the given ID.
final profileProvider = AsyncNotifierProvider.autoDispose
    .family<ProfileNotifier, Profile, String>(ProfileNotifier.new);

/// Shows the profile on this device at once, and syncs on start and resume.
class ProfileNotifier extends AsyncNotifier<Profile> {
  ProfileNotifier(this._userId);

  final String _userId;

  ProfileRepository get _repository => ref.read(profileRepositoryProvider);

  @override
  FutureOr<Profile> build() {
    final lifecycle = AppLifecycleListener(onResume: _sync);
    ref.onDispose(lifecycle.dispose);

    final local = _repository.getLocal(_userId);
    if (local == null) return _fetchFirst();
    Future(_sync).ignore();
    return local;
  }

  Future<Profile> _fetchFirst() async {
    final result = await _repository.sync(_userId);
    return result.getOrElse((failure) => throw failure);
  }

  Future<void> saveName(String name) async {
    state = AsyncData(await _repository.saveName(state.requireValue, name));
    await _sync();
  }

  /// Keeps showing the local profile if syncing fails.
  Future<void> _sync() async {
    final result = await _repository.sync(_userId);
    if (!ref.mounted) return;
    result.match((_) {}, (profile) => state = AsyncData(profile));
  }
}

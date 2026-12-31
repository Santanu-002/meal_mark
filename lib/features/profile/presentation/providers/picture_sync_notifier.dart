import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';

final pictureSyncProvider = AsyncNotifierProvider<PictureSyncNotifier, void>(
  PictureSyncNotifier.new,
);

/// Brings the picture on this device and the one of the account together, when
/// asked to. The profile does not know whether the account syncs.
class PictureSyncNotifier extends AsyncNotifier<void> {
  late Future<void> _cancelled;
  Future<void> _last = Future.value();

  /// First gets what there is on this device in order.
  @override
  Future<void> build() async {
    final session = ref.watch(sessionProvider);
    final cancelled = Completer<void>();
    ref.onDispose(cancelled.complete);
    _cancelled = cancelled.future;

    final ownerId = session.ownerId;
    if (ownerId == null) return;
    await ref.watch(pictureRepositoryProvider).saveLost(ownerId);
  }

  /// Lets the account go on with the picture from before signing in. With
  /// [replaces], even if it has one.
  Future<void> moveFromGuest({required bool replaces}) async {
    final session = ref.read(sessionProvider);
    if (session is! SignedIn) return;
    await ref
        .read(pictureRepositoryProvider)
        .moveGuestPicture(session.userId, replaces: replaces);
  }

  Future<void> copyToGuest() async {
    final ownerId = ref.read(ownerIdProvider);
    if (ownerId == null || ownerId == Guest.id) return;
    await ref.read(pictureRepositoryProvider).copyToGuest(ownerId);
  }

  /// Settles which picture stays if the account has another one: that here if it
  /// [replaces] it. Syncs from now on wait for this.
  Future<void> resolve({required bool replaces}) =>
      _last = _last.then((_) async {
        final session = ref.read(sessionProvider);
        if (session is! SignedIn) return;
        await ref
            .read(pictureRepositoryProvider)
            .resolve(session.userId, replaces: replaces);
      });

  /// One at a time. What fails is tried again the next time.
  Future<void> sync() => _last = _last.then((_) async {
    await future;
    final session = ref.read(sessionProvider);
    if (session is! SignedIn) return;
    await ref
        .read(pictureRepositoryProvider)
        .sync(session.userId, cancelled: _cancelled);
  });
}

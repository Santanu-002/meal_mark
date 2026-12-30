import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_di_providers.dart';

final sessionProvider = NotifierProvider<SessionNotifier, UserSession>(
  SessionNotifier.new,
);

/// Whose data on this device to show. Null when signed out.
final ownerIdProvider = Provider<String?>(
  (ref) => ref.watch(sessionProvider).ownerId,
);

/// Who is using the app: signed in, a guest, or signed out.
class SessionNotifier extends Notifier<UserSession> {
  @override
  UserSession build() {
    final repository = ref.watch(authRepositoryProvider);
    final changes = repository.watchSession().listen((next) => state = next);
    ref.onDispose(changes.cancel);
    return repository.session;
  }

  Future<void> continueAsGuest() => _setGuest(true);

  Future<void> leaveGuest() => _setGuest(false);

  Future<void> _setGuest(bool isGuest) async {
    final repository = ref.read(authRepositoryProvider);
    await repository.setGuest(isGuest: isGuest);
    state = repository.session;
  }
}

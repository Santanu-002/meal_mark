import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:meal_mark/app/router/routes/app_routes.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Moves between screens by itself when the user signs in, registers or
/// signs out.
final goRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoute.home.path,
    routes: appRoutes,
    redirect: (_, state) => _redirect(
      state.matchedLocation,
      ref.read(sessionProvider),
      ref.read(profileProvider),
    ),
  );
  ref
    ..listen(sessionProvider, (_, _) => router.refresh())
    ..listen(profileProvider, (_, _) => router.refresh())
    ..onDispose(router.dispose);
  return router;
});

/// Where to go instead of [location], or null to stay.
String? _redirect(
  String location,
  UserSession session,
  AsyncValue<Profile?> profile,
) {
  // Wait for the profile on this device, which takes a moment to read.
  if (session is SignedIn && profile.isLoading) return null;

  final isRegistered = profile.value?.isRegistered ?? false;
  final required = switch (session) {
    SignedOut() => AppRoute.welcome.path,
    SignedIn() when !isRegistered => AppRoute.registration.path,
    SignedIn() || Guest() => null,
  };
  if (required != null) return location == required ? null : required;

  final isOnboarding =
      location == AppRoute.welcome.path ||
      location == AppRoute.registration.path;
  return isOnboarding ? AppRoute.home.path : null;
}

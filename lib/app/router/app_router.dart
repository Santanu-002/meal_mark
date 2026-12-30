import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/app/router/routes/app_routes.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Moves between screens by itself when the user signs in, registers, finishes
/// the survey or signs out.
final goRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoute.home.path,
    routes: appRoutes,
    redirect: (_, state) => _redirect(
      state.matchedLocation,
      ref.read(sessionProvider),
      ref.read(profileProvider),
      ref.read(mealsProvider),
    ),
  );
  ref
    ..listen(sessionProvider, (_, _) => router.refresh())
    ..listen(profileProvider, (_, _) => router.refresh())
    ..listen(mealsProvider, (_, _) => router.refresh())
    ..onDispose(router.dispose);
  return router;
});

final _setupPaths = {
  AppRoute.welcome.path,
  AppRoute.registration.path,
  AppRoute.survey.path,
};

/// Where to go instead of [location], or null to stay.
String? _redirect(
  String location,
  UserSession session,
  AsyncValue<Profile?> profile,
  AsyncValue<List<Meal>> meals,
) {
  if (session is SignedOut) return _unlessAt(location, AppRoute.welcome);

  // Wait for what is on this device, which takes a moment to read.
  if (profile.isLoading) return null;
  final isRegistered = profile.value?.isRegistered ?? false;
  if (session is SignedIn && !isRegistered) {
    return _unlessAt(location, AppRoute.registration);
  }

  // Removed meals count, so removing the last one does not start the survey.
  if (meals.isLoading) return null;
  final isSetUp = meals.value?.isNotEmpty ?? true;
  if (!isSetUp) return _unlessAt(location, AppRoute.survey);

  return _setupPaths.contains(location) ? AppRoute.home.path : null;
}

String? _unlessAt(String location, AppRoute route) =>
    location == route.path ? null : route.path;

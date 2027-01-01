import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/app/router/routes/app_routes.dart';
import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Moves between screens by itself when the user signs in, registers, finishes
/// the survey or signs out.
final goRouterProvider = Provider<GoRouter>((ref) {
  final preferences = ref.watch(appPreferencesProvider);
  final router = GoRouter(
    initialLocation: AppRoute.home.path,
    routes: appRoutes,
    redirect: (_, state) {
      final location = state.matchedLocation;
      final session = ref.read(sessionProvider);
      final profile = ref.read(profileProvider);
      final meals = ref.read(mealsProvider);
      final opened = ref.read(accountOpenerProvider).unwrapPrevious();
      final hasGuestMeals = ref.read(hasGuestMealsProvider).value ?? false;
      final isAuthBusy = ref.read(authProvider).isLoading;

      final isSetupFinished = preferences.hasFinishedSetup;
      final target = _redirect(
        location,
        session,
        profile,
        meals,
        opened,
        hasGuestMeals,
        isAuthBusy: isAuthBusy,
        isAccountUnknown: ref.read(_isAccountUnknownProvider),
        isSetupFinished: isSetupFinished,
      );

      // Once a user finishes setup (or already has meals and a name), Welcome
      // and Survey are never shown again on this device.
      if (!isSetupFinished &&
          !isAuthBusy &&
          session is! SignedOut &&
          !profile.isLoading &&
          !meals.isLoading &&
          (meals.value?.isNotEmpty ?? false) &&
          (profile.value?.isRegistered ?? false)) {
        preferences.markSetupFinished();
      }
      return target;
    },
  );
  // Only what the redirect depends on. A refresh while a page is closing, such
  // as after saving a meal, would open it again.
  ref
    ..listen(sessionProvider, (_, _) => router.refresh())
    ..listen(
      authProvider.select((auth) => auth.isLoading),
      (_, _) => router.refresh(),
    )
    ..listen(
      profileProvider.select(
        (profile) => (
          profile.isLoading,
          profile.value == null,
          profile.value?.isRegistered,
        ),
      ),
      (_, _) => router.refresh(),
    )
    ..listen(
      mealsProvider.select((meals) => (meals.isLoading, meals.value?.isEmpty)),
      (_, _) => router.refresh(),
    )
    ..listen(
      accountOpenerProvider.select(
        (opened) => opened.unwrapPrevious().hasValue,
      ),
      (_, _) => router.refresh(),
    )
    ..listen(_isAccountUnknownProvider, (_, _) => router.refresh())
    ..listen(
      hasGuestMealsProvider.select((has) => has.value ?? false),
      (_, _) => router.refresh(),
    )
    ..onDispose(router.dispose);
  return router;
});

/// Whether it is not clear yet if the account that signed in is a new one.
final _isAccountUnknownProvider = Provider<bool>((ref) {
  if (ref.watch(sessionProvider) is! SignedIn) return false;
  // What was known before signing in does not count.
  final opened = ref.watch(accountOpenerProvider).unwrapPrevious();
  final profile = ref.watch(profileSyncProvider).unwrapPrevious();
  final needsProfile = ref.watch(needsProfileProvider);
  if (opened.hasError || needsProfile && profile.hasError) return false;
  return (needsProfile || !opened.hasValue) &&
      !AccountOpeningProgress.isRestoring(opened.progress);
});

final _surveyPaths = {
  AppRoute.survey.path,
  AppRoute.surveyMeal.path,
  AppRoute.surveyVendor.path,
  AppRoute.surveyPayment.path,
};

final _setupPaths = {
  AppRoute.welcome.path,
  AppRoute.registration.path,
  ..._surveyPaths,
};

/// Where to go instead of [location], or null to stay.
String? _redirect(
  String location,
  UserSession session,
  AsyncValue<Profile?> profile,
  AsyncValue<List<Meal>> meals,
  AsyncValue<void> opened,
  bool hasGuestMeals, {
  bool isAuthBusy = false,
  bool isAccountUnknown = false,
  bool isSetupFinished = false,
}) {
  // Hold the current screen while signing in, signing out, or switching
  // accounts so nothing flashes underneath the native Google picker.
  if (isAuthBusy) return null;

  if (session is SignedOut) {
    if (isSetupFinished) {
      return _setupPaths.contains(location) ? AppRoute.home.path : null;
    }
    return _unlessAt(location, AppRoute.welcome);
  }

  // Someone new goes straight from there to the survey.
  if (isAccountUnknown && location == AppRoute.welcome.path) return null;

  // Wait for what is on this device, which takes a moment to read.
  if (profile.isLoading) return null;
  if (session is SignedIn && profile.value == null) {
    return _unlessAt(location, AppRoute.registration);
  }

  // Wait until the account is open, and stay if that fails, to try again. What
  // Riverpod keeps from before signing in does not count.
  if (session is SignedIn && !opened.hasValue) {
    return _unlessAt(location, AppRoute.registration);
  }
  if (session is SignedIn && hasGuestMeals) {
    return _unlessAt(location, AppRoute.registration);
  }

  // Once first-time setup is done, Welcome, Survey and Name never reappear.
  if (isSetupFinished) {
    return _setupPaths.contains(location) ? AppRoute.home.path : null;
  }

  // Removed meals count, so removing the last one does not start the survey,
  // which also asks for a name.
  if (meals.isLoading) return null;
  final isSetUp = meals.value?.isNotEmpty ?? true;
  if (!isSetUp) {
    return _surveyPaths.contains(location) ? null : AppRoute.survey.path;
  }

  final isRegistered = profile.value?.isRegistered ?? false;
  if (!isRegistered) return _unlessAt(location, AppRoute.registration);

  return _setupPaths.contains(location) ? AppRoute.home.path : null;
}

String? _unlessAt(String location, AppRoute route) =>
    location == route.path ? null : route.path;

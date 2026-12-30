import 'package:go_router/go_router.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/home/presentation/screens/home_screen.dart';
import 'package:meal_mark/features/home/presentation/screens/settings_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/day_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/meals_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/vendors_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/registration_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:meal_mark/features/survey/presentation/screens/survey_screen.dart';

final appRoutes = [
  GoRoute(
    path: AppRoute.home.path,
    name: AppRoute.home.name,
    builder: (_, _) => const HomeScreen(),
  ),
  GoRoute(
    path: AppRoute.day.path,
    name: AppRoute.day.name,
    builder: (_, state) => DayScreen(
      date: parseIsoDate(state.pathParameters[AppRoute.dateParameter]!),
    ),
  ),
  GoRoute(
    path: AppRoute.settings.path,
    name: AppRoute.settings.name,
    builder: (_, _) => const SettingsScreen(),
  ),
  GoRoute(
    path: AppRoute.meals.path,
    name: AppRoute.meals.name,
    builder: (_, _) => const MealsScreen(),
  ),
  GoRoute(
    path: AppRoute.vendors.path,
    name: AppRoute.vendors.name,
    builder: (_, _) => const VendorsScreen(),
  ),
  GoRoute(
    path: AppRoute.welcome.path,
    name: AppRoute.welcome.name,
    builder: (_, _) => const WelcomeScreen(),
  ),
  GoRoute(
    path: AppRoute.registration.path,
    name: AppRoute.registration.name,
    builder: (_, _) => const RegistrationScreen(),
  ),
  GoRoute(
    path: AppRoute.survey.path,
    name: AppRoute.survey.name,
    builder: (_, _) => const SurveyScreen(),
  ),
];

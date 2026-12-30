import 'package:go_router/go_router.dart';

import 'package:meal_mark/features/home/presentation/screens/home_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/registration_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/welcome_screen.dart';

/// Every screen's address. Navigate with `context.goNamed(AppRoute.x.name)`.
enum AppRoute {
  home('/'),
  welcome('/welcome'),
  registration('/registration');

  const AppRoute(this.path);

  final String path;
}

final appRoutes = [
  GoRoute(
    path: AppRoute.home.path,
    name: AppRoute.home.name,
    builder: (_, _) => const HomeScreen(),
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
];

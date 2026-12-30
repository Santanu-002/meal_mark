import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/guest_buttons.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/home/presentation/screens/home_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/registration_gate.dart';

class MealMarkApp extends ConsumerWidget {
  const MealMarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    title: AppStrings.appName,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    home: switch (ref.watch(sessionProvider)) {
      SignedOut() => const WelcomeScreen(),
      Guest() => const HomeScreen(accountButton: GuestSignInButton()),
      SignedIn(:final userId) => RegistrationGate(
        userId: userId,
        builder: (profile) => HomeScreen(
          name: profile.displayName,
          accountButton: const SignOutButton(),
        ),
      ),
    },
  );
}

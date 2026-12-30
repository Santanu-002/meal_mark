import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/auth/presentation/auth_gate.dart';
import 'package:meal_mark/features/onboarding/presentation/welcome_page.dart';
import 'package:meal_mark/features/profile/presentation/profile_page.dart';

class MealMarkApp extends StatelessWidget {
  const MealMarkApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Meal Mark',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    home: const AuthGate(signedIn: ProfilePage(), signedOut: WelcomePage()),
  );
}

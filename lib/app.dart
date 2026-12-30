import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/features/auth/presentation/auth_gate.dart';
import 'package:meal_mark/features/profile/presentation/profile_page.dart';

class MealMarkApp extends StatelessWidget {
  const MealMarkApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Meal Mark',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.green),
    home: const AuthGate(child: ProfilePage()),
  );
}

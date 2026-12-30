import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.accountButton, this.name, super.key});

  /// Null for guests.
  final String? name;
  final Widget accountButton;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(AppStrings.appName),
      actions: [accountButton],
    ),
    body: Center(child: Text(HomeStrings.greeting(name))),
  );
}

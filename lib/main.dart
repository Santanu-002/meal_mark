import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/app.dart';
import 'package:meal_mark/app/bootstrap/app_bootstrap.dart';
import 'package:meal_mark/core/di/core_providers.dart';

Future<void> main() async {
  final bootstrap = await AppBootstrap.init();

  AppBootstrap.removeSplash();
  runApp(
    ProviderScope(
      // Users retry failed requests themselves, so automatic retries are off.
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(
          bootstrap.sharedPreferences,
        ),
      ],
      child: const MealMarkApp(),
    ),
  );
}

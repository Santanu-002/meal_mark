import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/app_router.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

class MealMarkApp extends ConsumerWidget {
  const MealMarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: AppStrings.appName,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    routerConfig: ref.watch(goRouterProvider),
  );
}

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

/// Shown instead of the app when it could not start.
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: AppStrings.appName,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    home: AppScaffold(
      body: ErrorMessage(
        message: AppStrings.somethingWentWrong,
        onRetry: onRetry,
      ),
    ),
  );
}

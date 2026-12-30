import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_colors.dart';

/// Short access to the theme and to messages for the user.
extension BuildContextX on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  AppColors get colors => AppColors.of(Theme.of(this).brightness);

  TextTheme get textTheme => Theme.of(this).textTheme;

  void showSnackBar(String message) =>
      ScaffoldMessenger.of(this).showSnackBar(SnackBar(content: Text(message)));
}

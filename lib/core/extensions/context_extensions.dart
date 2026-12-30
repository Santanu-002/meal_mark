import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_snack_bar.dart';
import 'package:meal_mark/core/theme/app_colors.dart';

/// Short access to the theme, the screen size and messages for the user.
extension BuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);

  /// Material's color roles.
  ColorScheme get colorScheme => theme.colorScheme;

  /// The app's own palette, for colors Material has no role for.
  AppColors get colors => AppColors.of(theme.brightness);

  TextTheme get textTheme => theme.textTheme;

  bool get isDarkMode => theme.brightness == Brightness.dark;

  double get width => MediaQuery.widthOf(this);

  double get height => MediaQuery.heightOf(this);

  void showSnackBar(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
    Widget? prefix,
  }) => AppSnackBar.show(this, message, type: type, prefix: prefix);
}

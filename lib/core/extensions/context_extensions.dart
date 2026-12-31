import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_colors.dart';

/// Short access to the theme, the phone's settings and the navigator.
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

  /// The user's text size.
  TextScaler get textScaler => MediaQuery.textScalerOf(this);

  /// Whether the user turned animations off.
  bool get hasNoAnimations => MediaQuery.disableAnimationsOf(this);

  /// Dates and weekdays, as the user's language writes them.
  MaterialLocalizations get localizations => MaterialLocalizations.of(this);

  /// To close a dialog or sheet with a result. Open pages with go_router.
  NavigatorState get navigator => Navigator.of(this);
}

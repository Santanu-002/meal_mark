import 'package:meal_mark/core/theme/app_colors.dart';

/// What a message or badge means. It decides the colors.
enum AppStatus {
  info,
  success,
  warning,
  error;

  StatusColors colorsOf(AppColors colors) => switch (this) {
    info => colors.infoMessage,
    success => colors.successMessage,
    warning => colors.warningMessage,
    error => colors.errorMessage,
  };
}

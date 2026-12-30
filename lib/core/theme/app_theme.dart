import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/theme/app_colors.dart';

/// Applies [AppColors] to Material, so standard widgets need no color setup.
abstract final class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colors = AppColors.of(brightness);
    return ThemeData(
      colorScheme: _scheme(brightness, colors),
      scaffoldBackgroundColor: colors.paper,
      canvasColor: colors.paper,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brand,
        foregroundColor: colors.onBrand,
      ),
    );
  }

  /// The seed fills in every role; `copyWith` applies the exact palette colors.
  static ColorScheme _scheme(Brightness brightness, AppColors colors) =>
      ColorScheme.fromSeed(
        seedColor: colors.brand,
        brightness: brightness,
      ).copyWith(
        primary: colors.action,
        onPrimary: colors.onAction,
        primaryContainer: colors.brand,
        onPrimaryContainer: colors.onBrand,
        secondary: colors.brandText,
        onSecondary: colors.surface,
        secondaryContainer: colors.brandTint,
        onSecondaryContainer: colors.ink,
        tertiary: colors.accent,
        onTertiary: AppColors.softBlack,
        error: AppColors.error,
        onError: AppColors.onStatus,
        errorContainer: colors.errorMessage.tint,
        onErrorContainer: colors.errorMessage.text,
        surface: colors.surface,
        surfaceContainerLowest: colors.surface,
        surfaceContainerLow: colors.surface,
        surfaceContainer: colors.surface,
        surfaceContainerHigh: colors.surface,
        surfaceContainerHighest: colors.surface,
        onSurface: colors.ink,
        onSurfaceVariant: colors.inkMuted,
        outline: colors.lineStrong,
        outlineVariant: colors.line,
      );
}

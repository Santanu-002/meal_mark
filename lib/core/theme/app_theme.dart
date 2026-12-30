import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Applies [AppColors] to Material, so standard widgets need no color setup.
abstract final class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

  static const _headline = TextStyle(
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
    height: 1.05,
  );

  static ThemeData _build(Brightness brightness) {
    final colors = AppColors.of(brightness);
    return ThemeData(
      colorScheme: _scheme(brightness, colors),
      scaffoldBackgroundColor: colors.paper,
      canvasColor: colors.paper,
      textTheme: const TextTheme(
        displayMedium: _headline,
        displaySmall: _headline,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        border: OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: colors.lineStrong),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brand,
        foregroundColor: colors.onBrand,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, AppSizes.control),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.md),
        ),
      ),
      cardTheme: const CardThemeData(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.lg),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.sm),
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

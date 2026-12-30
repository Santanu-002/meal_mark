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

  static const _button = ButtonStyle(
    minimumSize: WidgetStatePropertyAll(Size(0, AppSizes.control)),
    padding: WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    ),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(borderRadius: AppRadius.md),
    ),
  );

  /// A text button without padding. Its touch area stays 48 points high.
  static const plainButton = ButtonStyle(
    minimumSize: WidgetStatePropertyAll(Size.zero),
    padding: WidgetStatePropertyAll(EdgeInsets.zero),
    overlayColor: WidgetStatePropertyAll(Colors.transparent),
  );

  static ThemeData _build(Brightness brightness) {
    final colors = AppColors.of(brightness);
    final disabled = colors.ink.withValues(alpha: 0.38);

    return ThemeData(
      colorScheme: _scheme(brightness, colors),
      scaffoldBackgroundColor: colors.paper,
      canvasColor: colors.paper,
      disabledColor: disabled,
      textTheme: const TextTheme(
        displayMedium: _headline,
        displaySmall: _headline,
        // Button labels.
        labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? colors.ink.withValues(alpha: 0.06)
              : colors.surface,
        ),
        contentPadding: const EdgeInsets.all(AppSpacing.md),
        hintStyle: WidgetStateTextStyle.resolveWith(
          (states) => TextStyle(
            color: states.contains(WidgetState.disabled)
                ? disabled
                : colors.inkMuted,
          ),
        ),
        errorStyle: TextStyle(color: colors.errorMessage.text),
        errorMaxLines: 2,
        border: OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: colors.lineStrong),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brand,
        foregroundColor: colors.onBrand,
      ),
      // Tonal buttons use the filled button theme too.
      filledButtonTheme: const FilledButtonThemeData(style: _button),
      elevatedButtonTheme: const ElevatedButtonThemeData(style: _button),
      textButtonTheme: const TextButtonThemeData(style: _button),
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

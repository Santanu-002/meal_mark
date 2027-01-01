import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_picker_themes.dart';
import 'package:meal_mark/core/theme/app_text_theme.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Applies [AppColors] to Material, so standard widgets need no color setup.
abstract final class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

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
    final chipLabel = AppTextTheme.textTheme.labelLarge!;
    final fields = InputDecorationTheme(
      filled: true,
      fillColor: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? colors.ink.withValues(alpha: 0.06)
            : colors.surface,
      ),
      contentPadding: const EdgeInsets.all(AppSpacing.md),
      errorStyle: TextStyle(color: colors.errorMessage.text),
      errorMaxLines: 2,
      border: const OutlineInputBorder(borderRadius: AppRadius.md),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.md,
        borderSide: BorderSide(color: colors.lineStrong),
      ),
    );
    return ThemeData(
      colorScheme: _scheme(brightness, colors),
      scaffoldBackgroundColor: colors.paper,
      canvasColor: colors.paper,
      disabledColor: colors.ink.withValues(alpha: 0.38),
      textTheme: AppTextTheme.textTheme.apply(
        bodyColor: colors.ink,
        displayColor: colors.ink,
      ),
      inputDecorationTheme: fields,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brand,
        foregroundColor: colors.onBrand,
        titleTextStyle: AppTextTheme.appBarTitle.copyWith(
          color: colors.onBrand,
        ),
        // With the space inside an icon button, its icon lines up with the
        // body.
        actionsPadding: const EdgeInsetsDirectional.only(
          end:
              AppSpacing.lg -
              (AppSizes.minTouchTarget - AppSizes.actionIcon) / 2,
        ),
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) =>
            const Icon(AppIcons.back, size: AppSizes.icon),
      ),
      // Tonal buttons use the filled button theme too.
      filledButtonTheme: const FilledButtonThemeData(style: _button),
      elevatedButtonTheme: const ElevatedButtonThemeData(style: _button),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _button.copyWith(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: AppSpacing.md),
          ),
          side: WidgetStatePropertyAll(BorderSide(color: colors.lineStrong)),
        ),
      ),
      textButtonTheme: const TextButtonThemeData(style: _button),
      cardTheme: const CardThemeData(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.lg),
      ),
      chipTheme: ChipThemeData(
        showCheckmark: false,
        backgroundColor: colors.surface,
        selectedColor: colors.selected,
        labelStyle: chipLabel.copyWith(color: colors.ink),
        secondaryLabelStyle: chipLabel.copyWith(color: colors.onSelected),
        shape: const StadiumBorder(),
        side: BorderSide(color: colors.lineStrong),
      ),
      // From edge to edge, with no space of its own.
      dividerTheme: DividerThemeData(color: colors.line, space: 1),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.sm,
        ),
        horizontalTitleGap: AppSpacing.sm,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.paper,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: AppRadius.lg.topLeft),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: colors.line,
        labelStyle: AppTextTheme.textTheme.labelLarge,
        unselectedLabelStyle: AppTextTheme.textTheme.labelLarge,
      ),
      dialogTheme: AppPickerThemes.dialog(colors),
      menuTheme: MenuThemeData(style: AppPickerThemes.menu(colors)),
      dropdownMenuTheme: AppPickerThemes.dropdown(colors, fields),
      datePickerTheme: AppPickerThemes.date(colors),
      timePickerTheme: AppPickerThemes.time(colors),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        linearTrackColor: colors.line,
        borderRadius: AppRadius.sm,
        strokeWidth: AppSizes.stroke,
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.fixed),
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
        secondaryContainer: colors.selected,
        onSecondaryContainer: colors.onSelected,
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

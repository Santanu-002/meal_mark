import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Themes of what opens to pick a value: menus, and the date and time dialogs.
/// The picked value looks the same in all of them.
abstract final class AppPickerThemes {
  static const _dialogShape = RoundedRectangleBorder(
    borderRadius: AppRadius.lg,
  );

  static MenuStyle menu(AppColors colors) => MenuStyle(
    backgroundColor: WidgetStatePropertyAll(colors.surface),
    surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: AppRadius.md,
        side: BorderSide(color: colors.line),
      ),
    ),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(vertical: AppSpacing.sm),
    ),
  );

  /// The menu does not use the look of the other [fields] by itself.
  static DropdownMenuThemeData dropdown(
    AppColors colors,
    InputDecorationTheme fields,
  ) => DropdownMenuThemeData(
    inputDecorationTheme: fields,
    menuStyle: menu(colors),
  );

  static DialogThemeData dialog(AppColors colors) =>
      DialogThemeData(backgroundColor: colors.surface, shape: _dialogShape);

  static DatePickerThemeData date(AppColors colors) {
    final background = _whenSelected(colors.selected, null);
    final foreground = _whenSelected(colors.onSelected, colors.ink);
    return DatePickerThemeData(
      backgroundColor: colors.surface,
      shape: _dialogShape,
      headerBackgroundColor: colors.brand,
      headerForegroundColor: colors.onBrand,
      dayBackgroundColor: background,
      // Keeps Material's faded color for dates that cannot be picked.
      dayForegroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? colors.ink.withValues(alpha: 0.38)
            : foreground.resolve(states),
      ),
      todayBackgroundColor: background,
      todayForegroundColor: foreground,
      todayBorder: BorderSide(color: colors.lineStrong),
      yearBackgroundColor: background,
      yearForegroundColor: foreground,
      dividerColor: colors.line,
    );
  }

  static TimePickerThemeData time(AppColors colors) {
    final background = WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? colors.selected
          : colors.paper,
    );
    final foreground = WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? colors.onSelected
          : colors.ink,
    );
    return TimePickerThemeData(
      backgroundColor: colors.surface,
      shape: _dialogShape,
      hourMinuteShape: const RoundedRectangleBorder(borderRadius: AppRadius.md),
      hourMinuteColor: background,
      hourMinuteTextColor: foreground,
      dayPeriodShape: const RoundedRectangleBorder(borderRadius: AppRadius.md),
      dayPeriodBorderSide: BorderSide(color: colors.lineStrong),
      dayPeriodColor: background,
      dayPeriodTextColor: foreground,
      dialBackgroundColor: colors.paper,
      dialHandColor: colors.selected,
      dialTextColor: foreground,
      entryModeIconColor: colors.inkMuted,
    );
  }

  static WidgetStateProperty<Color?> _whenSelected(
    Color selected,
    Color? other,
  ) => WidgetStateProperty.resolveWith(
    (states) => states.contains(WidgetState.selected) ? selected : other,
  );
}

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_dot.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_icon.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// A date in the calendar, with a dot or an icon for each meal.
class CalendarDay extends StatelessWidget {
  const CalendarDay({
    required this.date,
    required this.dayMeals,
    required this.vendors,
    required this.colorOf,
    required this.hasIcons,
    required this.isToday,
    required this.onTap,
    super.key,
  });

  final DateTime date;
  final List<DayMeal> dayMeals;

  /// By ID.
  final Map<String, Vendor> vendors;
  final Color Function(DayMeal item) colorOf;

  /// Shows each meal's icon rather than a dot, for a week.
  final bool hasIcons;
  final bool isToday;
  final VoidCallback onTap;

  /// Nothing to show before the first meal was added.
  List<DayMeal> get _shown =>
      dayMeals.every((item) => item.state == DayMealState.notStarted)
      ? const []
      : dayMeals;

  String _describe(BuildContext context) => [
    if (isToday) MealsStrings.today,
    context.localizations.formatFullDate(date),
    for (final item in _shown)
      if (item.state != DayMealState.notStarted)
        [
          item.meal.name,
          MealsStrings.stateOf(item.state),
          ?vendors[item.vendorId]?.name,
        ].join(' '),
  ].join(', ');

  @override
  Widget build(BuildContext context) {
    final onTap = AppHaptic.tap.on(this.onTap);

    return Semantics(
      label: _describe(context),
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      // Its own Material, because an Ink would stay behind when the calendar
      // moves on the page.
      child: Material(
        type: isToday ? MaterialType.canvas : MaterialType.transparency,
        color: isToday ? context.colors.brandTint : null,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.md,
          side: isToday
              ? BorderSide(
                  color: context.colorScheme.secondary,
                  width: AppSizes.todayStroke,
                )
              : BorderSide.none,
        ),
        child: InkWell(
          borderRadius: AppRadius.md,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            constraints: const BoxConstraints(minHeight: AppSizes.avatar),
            child: Column(
              spacing: AppSpacing.sm,
              children: [
                _DayNumber(date.day),
                if (hasIcons)
                  _MealIcons(_shown, colorOf: colorOf)
                else
                  _MealDots(_shown, colorOf: colorOf),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DayNumber extends StatelessWidget {
  const _DayNumber(this.day);

  final int day;

  @override
  Widget build(BuildContext context) => Text(
    '$day',
    // Only as tall as its digits, so that the space above them matches the
    // space below the meals.
    style: context.textTheme.titleMedium?.copyWith(
      height: 0.7,
      leadingDistribution: TextLeadingDistribution.even,
    ),
  );
}

/// The meals of a day in a week.
class _MealIcons extends StatelessWidget {
  const _MealIcons(this.dayMeals, {required this.colorOf});

  final List<DayMeal> dayMeals;
  final Color Function(DayMeal item) colorOf;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.xs,
    children: [
      for (final item in dayMeals)
        MarkIcon(item.state, icon: item.meal.icon.data, color: colorOf(item)),
    ],
  );
}

/// The meals of a day in a month.
class _MealDots extends StatelessWidget {
  const _MealDots(this.dayMeals, {required this.colorOf});

  /// Two rows of three, on a small phone.
  static const _maxDots = 6;

  final List<DayMeal> dayMeals;
  final Color Function(DayMeal item) colorOf;

  @override
  Widget build(BuildContext context) {
    final hidden = dayMeals.length - _maxDots;

    return Column(
      spacing: AppSpacing.xs,
      children: [
        Wrap(
          spacing: AppSpacing.xxs,
          runSpacing: AppSpacing.xxs,
          alignment: WrapAlignment.center,
          children: [
            for (final item in dayMeals.take(_maxDots))
              MarkDot(item.state, color: colorOf(item)),
          ],
        ),
        if (hidden > 0) Text('+$hidden', style: context.textTheme.labelSmall),
      ],
    );
  }
}

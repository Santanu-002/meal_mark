import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

/// What days off are for: one meal, the meals from one vendor, or all.
typedef HolidayTarget = ({String? mealId, String? vendorId});

extension HolidayTargetLabel on HolidayTarget {
  String label(Iterable<Meal> meals, Iterable<Vendor> vendors) {
    final meal = meals.firstOrNullWhere((meal) => meal.id == mealId);
    final vendor = vendors.firstOrNullWhere((vendor) => vendor.id == vendorId);
    return meal?.name ??
        (vendor == null
            ? DaysOffStrings.allMeals
            : DaysOffStrings.mealsFrom(vendor.name));
  }
}

/// Describes days off in words.
extension HolidayLabels on HolidayRule {
  HolidayTarget get target => (mealId: mealId, vendorId: vendorId);

  String datesLabel(BuildContext context) {
    final localizations = context.localizations;
    final dates = switch (this.dates) {
      HolidayRange(:final from, :final to) when from == to =>
        localizations.formatMediumDate(from),
      HolidayRange(:final from, :final to?) =>
        '${localizations.formatShortDate(from)} – '
            '${localizations.formatShortDate(to)}',
      HolidayRange(:final from) => DaysOffStrings.since(
        localizations.formatMediumDate(from),
      ),
      MonthlyHoliday(:final weekday, :final weeks) => DaysOffStrings.everyWeek(
        weeks.sorted(),
        localizations.weekdayName(weekday),
      ),
      AlternateHoliday(:final from) => DaysOffStrings.everySecond(
        localizations.weekdayName(from.weekday),
        localizations.formatShortDate(from),
      ),
    };
    final time = minute?.asTime.format(context);
    return time == null ? dates : '$dates · ${DaysOffStrings.at(time)}';
  }
}

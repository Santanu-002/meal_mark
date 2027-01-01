import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// The color of [item] everywhere on home: its vendor's or its own, as the user
/// prefers. Null for a meal without a vendor.
Color? mealColorOf(BuildContext context, WidgetRef ref, DayMeal item) {
  final colors = ref.watch(
    mealSettingsProvider.select((settings) => settings.colors),
  );
  if (colors == CalendarColors.vendor) {
    return ref.watch(vendorsByIdProvider)[item.vendorId]?.color.of(context);
  }

  if (item.meal.color case final color?) return color.of(context);

  final meals = ref.watch(mealsProvider).value ?? const <Meal>[];
  final index = meals.indexWhere((meal) => meal.id == item.meal.id);
  final palette = context.colors.vendors;
  return palette[index % palette.length];
}

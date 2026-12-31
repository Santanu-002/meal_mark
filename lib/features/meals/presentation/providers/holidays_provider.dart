import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

/// The user's days off, oldest first.
final holidayRulesProvider = StreamProvider<List<HolidayRule>>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null
      ? Stream.value(const [])
      : ref.watch(holidayRepositoryProvider).watchRules(ownerId);
});

/// The days off that every meal has today, if any.
final currentHolidayProvider = Provider<HolidayRule?>((ref) {
  final today = ref.watch(todayProvider);
  final rules = ref.watch(holidayRulesProvider).value ?? const <HolidayRule>[];
  return rules.firstOrNullWhere(
    (rule) =>
        rule.isForAll &&
        rule.minute == null &&
        rule.dates is HolidayRange &&
        rule.dates.includes(today),
  );
});

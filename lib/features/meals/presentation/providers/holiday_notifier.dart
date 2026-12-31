import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/repositories/holiday_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/plan_changer.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

final holidayProvider = AsyncNotifierProvider<HolidayNotifier, void>(
  HolidayNotifier.new,
);

/// Changes the user's days off.
class HolidayNotifier extends AsyncNotifier<void>
    with ActionRunner, PlanChanger {
  HolidayRepository get _repository => ref.read(holidayRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<bool> save(HolidayRule rule) =>
      changePlan(() => _repository.saveRule(ref.read(ownerIdProvider)!, rule));

  Future<bool> remove(String ruleId) =>
      changePlan(() => _repository.removeRule(ruleId));

  /// Ends [rule] yesterday, so that today's meals are back.
  Future<bool> end(HolidayRule rule) {
    final yesterday = ref.read(todayProvider).plusDays(-1);
    return switch (rule.dates) {
      HolidayRange(:final from) when !from.isAfter(yesterday) => save(
        rule.copyWith(
          dates: HolidayDates.range(from: from, to: yesterday),
        ),
      ),
      _ => remove(rule.id),
    };
  }
}

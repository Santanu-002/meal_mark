import 'dart:async';

import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/repositories/holiday_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/auto_mark_notifier.dart';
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

final holidayProvider = AsyncNotifierProvider<HolidayNotifier, void>(
  HolidayNotifier.new,
);

/// Changes the user's days off.
class HolidayNotifier extends AsyncNotifier<void> with ActionRunner {
  HolidayRepository get _repository => ref.read(holidayRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<bool> save(HolidayRule rule) =>
      _change(() => _repository.saveRule(ref.read(ownerIdProvider)!, rule));

  Future<bool> remove(String ruleId) =>
      _change(() => _repository.removeRule(ruleId));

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

  /// Marks what is due by the old plan first.
  Future<bool> _change(Future<Result<Unit>> Function() action) async {
    await ref.read(autoMarkProvider.notifier).catchUp();
    return run(action);
  }
}

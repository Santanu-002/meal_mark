import 'dart:async';

import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/auto_mark_notifier.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

final markProvider = AsyncNotifierProvider<MarkNotifier, void>(
  MarkNotifier.new,
);

/// Marks meals, and records why a mark changed.
class MarkNotifier extends AsyncNotifier<void> with ActionRunner {
  MarkRepository get _repository => ref.read(markRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> save(MealMark mark, {ChangeReason? reason, String? note}) async {
    final isSaved = await run(
      () => _repository.saveMarks([mark], reason: reason, note: note),
    );
    // It may be due at another time now.
    if (isSaved) await ref.read(autoMarkProvider.notifier).catchUp();
  }

  /// Answers whether the user ate the unconfirmed [marks]: those on the dates
  /// in [eatenOn], and no others.
  Future<bool> confirm(
    List<MealMark> marks, {
    required Set<DateTime> eatenOn,
  }) async {
    final [eaten, skipped] = marks.partition(
      (mark) => eatenOn.contains(mark.date),
    );
    final isSaved = await run(
      () => _repository.saveMarks([
        for (final mark in eaten) mark.copyWith(status: MarkStatus.eaten),
      ]),
    );
    return isSaved && (skipped.isEmpty || await skip(skipped));
  }

  Future<bool> skip(List<MealMark> marks, {ChangeReason? reason}) => run(
    () => _repository.saveMarks([
      for (final mark in marks)
        mark.copyWith(status: MarkStatus.skipped, isAutomatic: false),
    ], reason: reason),
  );

  /// Meals that were marked automatically, although [rule] says they were off.
  Future<List<MealMark>> automaticMarksOf(HolidayRule rule) async {
    final today = ref.read(todayProvider);
    if (rule.minute != null) return const [];
    if (rule.dates case HolidayRange(:final from, :final to)
        when !from.isAfter(today)) {
      final result = await _repository.getAutomaticMarks(
        ref.read(ownerIdProvider)!,
        from: from,
        to: to == null || to.isAfter(today) ? today : to,
      );
      return [
        for (final mark in result.getOrElse((_) => const []))
          if (rule.applies(
            mealId: mark.mealId,
            vendorId: mark.vendorId,
            date: mark.date,
          ))
            mark,
      ];
    }
    return const [];
  }

  Future<void> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  }) => run(() => _repository.saveReason(changeId, reason, note: note));
}

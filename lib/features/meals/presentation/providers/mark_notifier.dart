import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';

final markProvider = AsyncNotifierProvider<MarkNotifier, void>(
  MarkNotifier.new,
);

/// Marks meals, and records why a mark changed.
class MarkNotifier extends AsyncNotifier<void> with ActionRunner {
  MarkRepository get _repository => ref.read(markRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> save(MealMark mark) => run(() => _repository.saveMark(mark));

  Future<void> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  }) => run(() => _repository.saveReason(changeId, reason, note: note));
}

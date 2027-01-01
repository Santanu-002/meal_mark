import 'package:dartx/dartx.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/meal.dart';

part 'marking.freezed.dart';

/// How meals are marked. Each [Meal] has its own, and the settings can change it
/// for all of them.
@freezed
abstract class Marking with _$Marking {
  const factory Marking({
    required bool isAutomatic,

    /// Minutes between a meal and its automatic mark.
    @Default(Meal.usualAutoDelay) int autoDelay,

    /// Tells the user about each automatic mark.
    @Default(false) bool notifies,
  }) = _Marking;

  const Marking._();

  /// By hand, there is nothing to tell.
  bool get tells => isAutomatic && notifies;

  factory Marking.of(Meal meal) => Marking(
    isAutomatic: meal.isAutomatic,
    autoDelay: meal.autoDelay,
    notifies: meal.notifiesWhenMarked,
  );

  /// What most [meals] do, and so what a new one starts with.
  factory Marking.usualOf(Iterable<Meal> meals) {
    final automatic = meals.count((meal) => meal.isAutomatic);
    final isAutomatic = automatic > 0 && automatic * 2 >= meals.length;
    final alike = meals.where((meal) => meal.isAutomatic == isAutomatic);
    return Marking(
      isAutomatic: isAutomatic,
      autoDelay:
          _mostCommon(alike.map((meal) => meal.autoDelay)) ??
          Meal.usualAutoDelay,
      notifies:
          _mostCommon(alike.map((meal) => meal.notifiesWhenMarked)) ?? false,
    );
  }

  /// Whether [meals] are not all marked the same way.
  static bool differs(Iterable<Meal> meals) =>
      meals
          .map(
            (meal) => meal.isAutomatic
                ? (meal.autoDelay, meal.notifiesWhenMarked)
                : null,
          )
          .toSet()
          .length >
      1;

  /// Marks [meal] this way from [now] on. By hand, it keeps the rest for when it
  /// is automatic again.
  Meal applyTo(Meal meal, DateTime now) {
    if (!isAutomatic) return meal.copyWith(autoFrom: null);
    return (meal.isAutomatic ? meal : meal.markedFrom(now)).copyWith(
      autoDelay: autoDelay,
      notifiesWhenMarked: notifies,
    );
  }

  static T? _mostCommon<T>(Iterable<T> values) => values
      .groupBy((value) => value)
      .values
      .maxBy((same) => same.length)
      ?.first;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_mark.freezed.dart';

enum MarkStatus {
  eaten,
  skipped,

  /// Marked once, then unmarked by the user.
  cleared,
}

/// What happened with a meal on a date.
@freezed
abstract class MealMark with _$MealMark {
  const factory MealMark({
    required String mealId,
    required DateTime date,
    required MarkStatus status,
    required int halfPlates,
    String? vendorId,
  }) = _MealMark;
}

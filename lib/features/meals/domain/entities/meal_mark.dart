import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_mark.freezed.dart';

enum MarkStatus {
  /// Changed in advance, for that date only.
  planned,
  eaten,
  skipped,

  /// Marked once, then unmarked by the user.
  cleared,

  /// Due while the app was not opened for long, so the user is asked first.
  unconfirmed,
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

    /// When it was planned for, in minutes after midnight, if known.
    int? minute,

    /// Marked by the app, and not changed by the user since.
    @Default(false) bool isAutomatic,

    /// The price of a plate, if it was not the usual one.
    int? pricePaise,

    /// Skipped, but still to be paid for.
    @Default(false) bool isCharged,
  }) = _MealMark;

  const MealMark._();

  static const _endOfDay = Duration.minutesPerDay;

  /// Whether the meal is still to come, so that a cleared mark was no answer.
  bool isAhead(DateTime now) => time.isAfter(now);

  /// When the meal is, in local time: the end of the day if that is not known.
  DateTime get time =>
      DateTime(date.year, date.month, date.day, 0, minute ?? _endOfDay);
}

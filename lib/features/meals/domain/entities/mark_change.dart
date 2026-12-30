import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

part 'mark_change.freezed.dart';

/// Why the user changed a mark. Always optional.
enum ChangeReason {
  didNotEat,
  ateOutside,
  away,
  notDelivered,
  extraPlate,
  otherVendor,
  mistake,
  other;

  static const _notEaten = [
    didNotEat,
    ateOutside,
    away,
    notDelivered,
    mistake,
    other,
  ];
  static const _eaten = [extraPlate, otherVendor, mistake, other];

  static List<ChangeReason> optionsFor(MarkStatus status) =>
      status == MarkStatus.eaten ? _eaten : _notEaten;
}

/// One version of a mark, in the history of a meal on a date.
@freezed
abstract class MarkChange with _$MarkChange {
  const factory MarkChange({
    required String id,
    required DateTime changedAt,
    required MealMark mark,
    ChangeReason? reason,

    /// The user's own words, for [ChangeReason.other].
    String? note,
  }) = _MarkChange;

  static const maxNoteLength = 100;
}

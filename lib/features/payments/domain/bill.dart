import 'package:dartx/dartx.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// One thing on a bill.
sealed class BillLine extends Equatable {
  const BillLine();

  /// Stays the same while the line changes.
  Object get id;

  /// Where it belongs on the bills.
  DateTime get date;

  /// What it adds to what the user owes. Null if that is not known.
  int? get paise;
}

/// A meal that was eaten or skipped.
class MealLine extends BillLine {
  const MealLine(this.mark, {required this.paise, this.dish});

  final MealMark mark;
  final String? dish;

  @override
  final int? paise;

  @override
  Object get id => (mark.mealId, mark.date);

  @override
  DateTime get date => mark.date;

  bool get isCounted => mark.status == MarkStatus.eaten || mark.isCharged;

  @override
  List<Object?> get props => [mark, paise, dish];
}

/// A payment, a charge or the like.
class EntryLine extends BillLine {
  const EntryLine(this.entry);

  final VendorEntry entry;

  @override
  Object get id => entry.id;

  /// A payment for later meals only is not on the bills before them.
  @override
  DateTime get date => entry.useFrom?.orLater(entry.date) ?? entry.date;

  @override
  int get paise => entry.kind.isCredit ? -entry.amountPaise : entry.amountPaise;

  @override
  List<Object?> get props => [entry];
}

/// What happened in a period. Amounts are what the user owes: below zero, that
/// much is paid ahead.
class Bill extends Equatable {
  const Bill({
    required this.dates,
    required this.opening,
    required this.lines,
    this.unpricedBefore = 0,
    this.awaitsFixed = false,
  });

  final DateRange dates;

  /// Owed when it started, which is the [closing] of the bill before it.
  final int opening;

  /// Oldest first.
  final List<BillLine> lines;

  /// Meals on earlier bills that [opening] leaves out, because their price is
  /// not known.
  final int unpricedBefore;

  /// Whether the fixed amount is still to be added when it ends.
  final bool awaitsFixed;

  int get closing => opening + lines.sumBy((line) => line.paise ?? 0);

  Iterable<MealLine> get meals =>
      lines.whereType<MealLine>().where((line) => line.isCounted);

  int get unpricedMeals => meals.count((line) => line.paise == null);

  /// What the entries of each kind come to.
  Map<EntryKind, int> get entryTotals => lines
      .whereType<EntryLine>()
      .groupBy((line) => line.entry.kind)
      .mapValues((lines) => lines.value.sumBy((line) => line.paise));

  bool isRunning(DateTime today) => !dates.to.isBefore(today);

  bool contains(DateTime date) =>
      !date.isBefore(dates.from) && !date.isAfter(dates.to);

  /// What to add so that [closing] becomes [total]. Null if it already
  /// is.
  VendorEntry? correctionTo(
    int total, {
    required String vendorId,
    required DateTime today,
  }) {
    final difference = total - closing;
    if (difference == 0) return null;
    return VendorEntry(
      id: const Uuid().v4(),
      vendorId: vendorId,
      kind: difference > 0 ? EntryKind.correctionUp : EntryKind.correctionDown,
      amountPaise: difference.abs(),
      date: isRunning(today) ? today : dates.to,
    );
  }

  @override
  List<Object?> get props => [
    dates,
    opening,
    lines,
    unpricedBefore,
    awaitsFixed,
  ];
}

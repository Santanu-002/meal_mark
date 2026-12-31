import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'vendor_entry.freezed.dart';

enum EntryKind {
  payment(isCredit: true),
  discount(isCredit: true),

  /// Such as extra roti or a delivery fee.
  charge,

  /// Money the vendor gave back.
  refund,

  /// The amount of a bill that is always the same.
  fixed,

  /// Owed before the app was used.
  openingDue,

  /// Left of what was paid before the app was used. No longer added, but still
  /// saved for those who did.
  openingAdvance(isCredit: true),

  /// Added or taken off so that a bill matches the vendor's total.
  correctionUp,
  correctionDown(isCredit: true);

  const EntryKind({this.isCredit = false});

  /// Whether it lowers what the user owes.
  final bool isCredit;

  bool get isCorrection => this == correctionUp || this == correctionDown;

  /// What else the user can add. The others are added by the app.
  static const otherThanPayment = [charge, discount, refund];
}

/// Anything other than a meal that changes what a vendor is owed.
@freezed
abstract class VendorEntry with _$VendorEntry {
  const factory VendorEntry({
    required String id,
    required String vendorId,
    required EntryKind kind,
    required int amountPaise,
    required DateTime date,

    /// A payment for meals from this date on only. Null pays for anything.
    DateTime? useFrom,
    String? note,
  }) = _VendorEntry;

  const VendorEntry._();

  static const maxNoteLength = 60;

  /// Splits a payment for later meals, so that it clears an earlier [due]
  /// first.
  List<VendorEntry> clearing(int due) => [
    copyWith(amountPaise: min(due, amountPaise), useFrom: null),
    if (amountPaise > due)
      copyWith(id: const Uuid().v4(), amountPaise: amountPaise - due),
  ];
}

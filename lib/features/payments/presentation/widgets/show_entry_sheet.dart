import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/entry_sheet.dart';

/// Opens [entry], or a new one of one of the [kinds].
void showEntrySheet(
  BuildContext context,
  WidgetRef ref, {
  required String vendorId,
  required List<EntryKind> kinds,
  VendorEntry? entry,
}) {
  final payments = ref.read(paymentProvider.notifier);
  final account = ref.read(accountsProvider).value?[vendorId];
  showAppSheet(
    context,
    EntrySheet(
      vendorId: vendorId,
      kinds: kinds,
      entry: entry,
      today: ref.read(todayProvider),
      unpaidBefore: (date) => account?.unpaidBefore(date) ?? 0,
      onSaved: payments.saveEntries,
      onRemoved: (entry) => payments.removeEntry(entry.id),
    ),
  );
}

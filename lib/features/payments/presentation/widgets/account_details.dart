import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/bills_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/account_card.dart';
import 'package:meal_mark/features/payments/presentation/widgets/entry_list.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_list_section.dart';
import 'package:meal_mark/features/payments/presentation/widgets/show_entry_sheet.dart';

/// Everything about paying a vendor: the balance, how they charge, and each
/// price and payment.
class AccountDetails extends ConsumerWidget {
  const AccountDetails({
    required this.terms,
    required this.account,
    required this.onEditTerms,
    required this.onOpenBills,
    required this.onOpenMenu,
    super.key,
  });

  final PaymentTerms terms;
  final Account account;
  final VoidCallback onEditTerms;
  final VoidCallback onOpenBills;

  /// Opens the menu with this ID, or a new one.
  final ValueChanged<String?> onOpenMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = [
      for (final entry
          in ref.watch(vendorEntriesProvider).value ?? const <VendorEntry>[])
        if (entry.vendorId == terms.vendorId) entry,
    ];
    void open(List<EntryKind> kinds, [VendorEntry? entry]) => showEntrySheet(
      context,
      ref,
      vendorId: terms.vendorId,
      kinds: kinds,
      entry: entry,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AccountCard(account),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [
            AppButton(
              label: PaymentsStrings.addPayment,
              onPressed: () => open(const [EntryKind.payment]),
            ),
            AppButton(
              label: PaymentsStrings.addOther,
              variant: AppButtonVariant.tonal,
              onPressed: () => open(EntryKind.otherThanPayment),
            ),
          ],
        ),
        Column(
          spacing: AppSpacing.sm,
          children: [
            AppCardTile(
              leading: const Icon(AppIcons.bill),
              title: BillsStrings.bills,
              subtitle: const Text(BillsStrings.billsHelp),
              onTap: onOpenBills,
            ),
            AppCardTile(
              leading: const Icon(AppIcons.payment),
              title: PaymentsStrings.howYouPay,
              subtitle: Text(
                PaymentsStrings.summaryOf(
                  terms.charging,
                  terms.fixedPaise,
                  terms.cycle,
                  terms.cycleDays,
                ),
              ),
              onTap: onEditTerms,
            ),
          ],
        ),
        if (terms.charging == Charging.perPlate)
          PriceListSection(terms, onOpenMenu: onOpenMenu),
        EntryList(
          entries: entries,
          onOpen: (entry) => open([entry.kind], entry),
        ),
      ],
    );
  }
}

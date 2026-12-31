import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/bills_strings.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/date_range_text.dart';

/// The bills of a vendor, newest first.
class VendorBillsScreen extends ConsumerWidget {
  const VendorBillsScreen({
    required this.vendorId,
    required this.onOpen,
    super.key,
  });

  final String? vendorId;
  final ValueChanged<Bill> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppScaffold(
    title: BillsStrings.bills,
    hasPadding: false,
    body: AsyncView(
      value: ref.watch(billsProvider(vendorId)),
      onRetry: () => reloadAccounts(ref),
      loading: const ListSkeleton(padding: AppScaffold.padding),
      builder: (bills) => ListView.separated(
        padding: AppScaffold.padding,
        itemCount: bills.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          final bill = bills[index];
          return AppCardTile(
            key: ValueKey(bill.dates),
            title: context.localizations.formatRange(bill.dates),
            subtitle: Text(BillsStrings.summaryOf(bill)),
            onTap: () => onOpen(bill),
          );
        },
      ),
    ),
  );
}

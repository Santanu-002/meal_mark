import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/bills_strings.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/bill_line_tile.dart';
import 'package:meal_mark/features/payments/presentation/widgets/bill_summary.dart';
import 'package:meal_mark/features/payments/presentation/widgets/bill_total_sheet.dart';

/// Everything on the bill of a date.
class BillScreen extends ConsumerWidget {
  const BillScreen({required this.vendorId, required this.date, super.key});

  final String? vendorId;
  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref
      ..showErrorsOf(paymentProvider)
      ..showErrorsOf(markProvider);
    final today = ref.watch(todayProvider);

    return AppScaffold(
      title: BillsStrings.bill,
      hasPadding: false,
      body: AsyncView(
        value: ref.watch(billsProvider(vendorId)),
        onRetry: () => reloadAccounts(ref),
        loading: const ListSkeleton(padding: AppScaffold.padding),
        builder: (bills) {
          final bill = bills.firstOrNullWhere((bill) => bill.contains(date));
          if (bill == null) {
            return ErrorMessage(
              message: AppStrings.notFound,
              actionLabel: AppStrings.goBack,
              onAction: context.navigator.maybePop,
            );
          }
          final lines = bill.lines;

          return ListView.separated(
            padding: AppScaffold.padding,
            itemCount: lines.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, index) => index > 0
                ? BillLineTile(
                    lines[index - 1],
                    key: ValueKey(lines[index - 1].id),
                    vendorId: vendorId!,
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.lg,
                    children: [
                      BillSummary(bill, isRunning: bill.isRunning(today)),
                      if (bill.unpricedBefore + bill.unpricedMeals > 0)
                        const Text(BillsStrings.needsPrices)
                      else if (bill.awaitsFixed)
                        const Text(BillsStrings.needsFixed)
                      else
                        AppButton(
                          label: BillsStrings.setTotal,
                          variant: AppButtonVariant.tonal,
                          onPressed: () => showAppSheet(
                            context,
                            BillTotalSheet(
                              vendorId: vendorId!,
                              bill: bill,
                              today: today,
                              onSaved: (entry) => ref
                                  .read(paymentProvider.notifier)
                                  .saveEntries([entry]),
                            ),
                          ),
                        ),
                      Text(
                        BillsStrings.dayByDay,
                        style: context.textTheme.titleLarge,
                      ),
                      if (lines.isEmpty) const Text(BillsStrings.nothing),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

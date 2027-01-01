import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_tile.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/balance_text.dart';

/// Where the user stands with each vendor they pay.
class BalanceList extends ConsumerWidget {
  const BalanceList({required this.onOpen, this.vendorId, super.key});

  final ValueChanged<Vendor> onOpen;

  /// Only this vendor, unless null.
  final String? vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendors = ref.watch(vendorsByIdProvider);

    return AsyncView(
      value: ref.watch(accountsProvider),
      onRetry: () => reloadAccounts(ref),
      loading: const ListSkeleton(count: 1),
      builder: (accounts) {
        final shown = [
          for (final MapEntry(key: id, value: account) in accounts.entries)
            if (vendors[id] case final vendor?
                when (vendorId ?? id) == id &&
                    // Someone who was removed may still be owed.
                    (!vendor.isArchived || !account.isSettled))
              (vendor, account),
        ];
        if (shown.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Text(
              PaymentsStrings.payments,
              style: context.textTheme.headlineMedium,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.sm,
              children: [
                for (final (vendor, account) in shown)
                  VendorTile(
                    vendor,
                    key: ValueKey(vendor.id),
                    subtitle: BalanceText(account),
                    onTap: () => onOpen(vendor),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

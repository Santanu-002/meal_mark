import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/account_details.dart';

/// What the user owes a vendor and has paid them.
class VendorAccountScreen extends ConsumerWidget {
  const VendorAccountScreen({
    required this.vendorId,
    required this.onEdit,
    required this.onEditTerms,
    required this.onOpenBills,
    required this.onOpenMenu,
    super.key,
  });

  final String? vendorId;
  final ValueChanged<Vendor> onEdit;

  /// Opens how the vendor is paid, also to set it up.
  final ValueChanged<Vendor> onEditTerms;
  final ValueChanged<Vendor> onOpenBills;

  /// Opens the menu with this ID, or a new one.
  final void Function(Vendor vendor, String? menuId) onOpenMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref
      ..showErrorsOf(paymentProvider)
      ..showErrorsOf(mealEditorProvider);
    final vendor = ref.watch(vendorsByIdProvider)[vendorId];
    if (vendor == null) return const AppScaffold(body: SizedBox.shrink());

    return AppScaffold(
      title: vendor.name,
      layout: AppScaffoldLayout.scroll,
      actions: [
        if (!vendor.isArchived)
          AppIconButton(
            label: MealsStrings.editProvider,
            icon: AppIcons.edit,
            onPressed: () => onEdit(vendor),
          ),
      ],
      body: AsyncView(
        value: ref.watch(accountsProvider),
        onRetry: () => reloadAccounts(ref),
        builder: (accounts) {
          final terms = ref
              .watch(paymentTermsProvider)
              .value
              ?.firstOrNullWhere((terms) => terms.vendorId == vendor.id);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              if (vendor.isArchived)
                Text(
                  terms == null
                      ? PaymentsStrings.removedProvider
                      : PaymentsStrings.removedWithPayments,
                ),
              if ((terms, accounts[vendor.id]) case (
                final terms?,
                final account?,
              ))
                AccountDetails(
                  terms: terms,
                  account: account,
                  onEditTerms: () => onEditTerms(vendor),
                  onOpenBills: () => onOpenBills(vendor),
                  onOpenMenu: (menuId) => onOpenMenu(vendor, menuId),
                )
              else if (!vendor.isArchived)
                AppMessageCard(
                  title: PaymentsStrings.offerTitle,
                  message: PaymentsStrings.offerMessage,
                  actions: [
                    AppButton(
                      label: PaymentsStrings.setUp,
                      variant: AppButtonVariant.tonal,
                      onPressed: () => onEditTerms(vendor),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

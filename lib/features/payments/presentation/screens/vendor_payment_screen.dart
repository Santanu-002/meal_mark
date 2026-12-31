import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/payment_form.dart';

/// Sets up how a vendor is paid, or changes it.
class VendorPaymentScreen extends ConsumerWidget {
  const VendorPaymentScreen({required this.vendorId, super.key});

  final String? vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final payments = ref.read(paymentProvider.notifier);
    final today = ref.watch(todayProvider);
    final vendor = ref.watch(vendorsByIdProvider)[vendorId];
    if (vendor == null) return const AppScaffold(body: SizedBox.shrink());

    final allTerms = ref.watch(paymentTermsProvider);
    if (!allTerms.hasValue) {
      return AppScaffold(
        title: vendor.name,
        body: AsyncView(
          value: allTerms,
          onRetry: () => ref.invalidate(paymentTermsProvider),
          builder: (_) => const SizedBox.shrink(),
        ),
      );
    }

    final terms = allTerms.requireValue.firstOrNullWhere(
      (terms) => terms.vendorId == vendor.id,
    );
    return PaymentForm(
      vendorName: vendor.name,
      today: today,
      terms: terms,
      asksCountFrom: true,
      setup: terms == null
          ? PaymentSetup.usual(vendor.id, today)
          : PaymentSetup.of(terms),
      onSaved: (setup) => terms == null
          ? payments.start([setup])
          : payments.change(terms, setup),
      onRemoved: terms == null ? null : () => payments.stop(vendor.id),
    );
  }
}

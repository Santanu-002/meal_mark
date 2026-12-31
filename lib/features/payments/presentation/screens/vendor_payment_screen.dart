import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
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
    final marks = ref.watch(
      marksProvider((
        from: today.monthAfter(-PaymentSetup.maxMonths),
        to: today,
      )),
    );
    final loaded = [
      allTerms,
      marks,
      ref.watch(holidayRulesProvider),
    ].whenAllLoaded(() => null);
    if (!loaded.hasValue) {
      return AppScaffold(
        title: vendor.name,
        body: AsyncView(
          value: loaded,
          onRetry: () => reloadAccounts(ref),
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
      meals: ref.watch(activeMealsProvider),
      rules: ref.watch(holidayRulesProvider).value ?? const [],
      marks: marks.requireValue,
      onSaved: (start) => terms == null
          ? payments.start([start])
          : payments.change(terms, start.setup),
      onRemoved: terms == null ? null : () => payments.stop(vendor.id),
    );
  }
}

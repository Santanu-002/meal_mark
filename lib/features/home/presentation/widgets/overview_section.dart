import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_calendar.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/balance_list.dart';

/// The month or week so far, and what is owed.
class OverviewSection extends ConsumerWidget {
  const OverviewSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendorId = ref.watch(vendorFilterProvider);
    final hasPayments = ref.watch(
      paymentTermsProvider.select((terms) => terms.value?.isNotEmpty ?? false),
    );

    // A week is shorter than a month.
    return KeepHeight(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          MealCalendar(
            vendorId: vendorId,
            onDayTap: (date) => context.pushNamed(
              AppRoute.day.name,
              pathParameters: {AppRoute.dateParameter: date.isoDate},
            ),
          ),
          if (hasPayments)
            BalanceList(
              vendorId: vendorId,
              onOpen: (vendor) => context.pushNamed(
                AppRoute.vendorAccount.name,
                queryParameters: {AppRoute.idParameter: vendor.id},
              ),
            ),
        ],
      ),
    );
  }
}

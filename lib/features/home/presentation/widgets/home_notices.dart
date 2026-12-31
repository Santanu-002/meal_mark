import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/presentation/providers/open_notices_notifier.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/current_holiday_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/gap_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_offer_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notifications_off_card.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/payments_offer_card.dart';

/// Questions and offers for the user, if there are any, each with a gap below.
/// All look like the banners in the settings, and can be closed. An offer is
/// then answered. The others are still open, and come back after a while.
class HomeNotices extends ConsumerWidget {
  const HomeNotices({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(mealSettingsProvider);
    final open = ref.watch(openNoticesProvider);
    void close(HomeNotice notice) =>
        ref.read(openNoticesProvider.notifier).close(notice);
    void save(MealSettings settings) =>
        ref.read(mealSettingsProvider.notifier).save(settings);

    final notices = [
      if (ref.watch(currentHolidayProvider) case final rule?
          when open.contains(HomeNotice.holiday))
        CurrentHolidayCard(rule, onClose: () => close(HomeNotice.holiday)),
      if (ref.watch(unconfirmedMarksProvider).value case final marks?
          when marks.isNotEmpty && open.contains(HomeNotice.gap))
        GapCard(marks, onClose: () => close(HomeNotice.gap)),
      // One offer at a time, so that today’s meals stay in view.
      if (ref.watch(missesNotificationsProvider) &&
          !settings.hasDeclinedNotifications)
        NotificationsOffCard(
          onClose: () =>
              save(settings.copyWith(hasDeclinedNotifications: true)),
        )
      else if (ref.watch(offersMarkingProvider))
        MarkingOfferCard(
          onClose: () => save(settings.copyWith(hasChosenMarking: true)),
        )
      else if (ref.watch(offersPaymentsProvider))
        PaymentsOfferCard(
          onClose: () => save(settings.copyWith(hasChosenPayments: true)),
          onSetUp: () => switch (ref.read(activeVendorsProvider)) {
            [final vendor] => context.pushNamed(
              AppRoute.vendorPayment.name,
              queryParameters: {AppRoute.idParameter: vendor.id},
            ),
            _ => context.pushNamed(AppRoute.vendors.name),
          },
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final notice in notices)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: notice,
          ),
      ],
    );
  }
}

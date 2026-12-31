import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/presentation/providers/sync_offer_open_notifier.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/current_holiday_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/gap_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/guest_meals_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_offer_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notifications_off_card.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/payments_offer_card.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_offer_card.dart';

/// Questions and offers for the user, if there are any, each with a gap below.
class HomeNotices extends ConsumerWidget {
  const HomeNotices({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(mealSettingsProvider);
    final notices = [
      if (ref.watch(hasGuestMealsProvider).value ?? false)
        const GuestMealsCard(),
      if (ref.watch(currentHolidayProvider) case final rule?)
        CurrentHolidayCard(rule),
      if (ref.watch(unconfirmedMarksProvider).value case final marks?
          when marks.isNotEmpty)
        GapCard(marks),
      // One offer at a time, so that today’s meals stay in view.
      if (ref.watch(missesNotificationsProvider) &&
          !settings.hasDeclinedNotifications)
        NotificationsOffCard(
          onDeclined: () => ref
              .read(mealSettingsProvider.notifier)
              .save(settings.copyWith(hasDeclinedNotifications: true)),
        )
      else if (ref.watch(offersSyncProvider) &&
          ref.watch(syncOfferOpenProvider))
        SyncOfferCard(onClose: ref.read(syncOfferOpenProvider.notifier).close)
      else if (ref.watch(offersMarkingProvider))
        const MarkingOfferCard()
      else if (ref.watch(offersPaymentsProvider))
        PaymentsOfferCard(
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

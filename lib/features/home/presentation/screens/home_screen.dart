import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/current_holiday_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_meals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/guest_meals_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/gap_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_offer_card.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_calendar.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_filter.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/balance_list.dart';
import 'package:meal_mark/features/payments/presentation/widgets/payments_offer_card.dart';

/// Today's meals, ready to mark, the month so far and what is owed.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref
      ..showErrorsOf(autoMarkProvider)
      ..showErrorsOf(paymentProvider)
      ..listen(autoMarkProvider, (_, next) {
        if (next case AsyncData(:final value) when value > 0) {
          context.showSnackBar(MarkingStrings.markedEarlier(value));
        }
      });
    final vendorId = ref.watch(vendorFilterProvider);
    // While they load or fail to, DayMeals shows it.
    final hasNoMeals =
        ref.watch(mealsProvider).hasValue &&
        ref.watch(activeMealsProvider).isEmpty;

    return AppScaffold(
      title: AppStrings.appName,
      layout: AppScaffoldLayout.scroll,
      actions: [
        AppIconButton(
          label: HomeStrings.settings,
          icon: Icons.settings_rounded,
          onPressed: () => context.pushNamed(AppRoute.settings.name),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          if (ref.watch(hasGuestMealsProvider).value ?? false)
            const GuestMealsCard(),
          if (ref.watch(currentHolidayProvider) case final rule?)
            CurrentHolidayCard(rule),
          if (ref.watch(unconfirmedMarksProvider).value case final marks?
              when marks.isNotEmpty)
            GapCard(marks),
          if (ref.watch(offersMarkingProvider))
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
          Row(
            spacing: AppSpacing.md,
            children: [
              Text(MealsStrings.today, style: context.textTheme.headlineMedium),
              if (ref.watch(activeVendorsProvider).length > 1)
                const Expanded(child: VendorFilter()),
            ],
          ),
          if (hasNoMeals)
            AppButton(
              label: MealsStrings.addMeal,
              variant: AppButtonVariant.tonal,
              onPressed: () => context.pushNamed(AppRoute.meals.name),
            )
          else
            DayMeals(date: ref.watch(todayProvider), vendorId: vendorId),
          const SizedBox(height: AppSpacing.sm),
          // A week is shorter than a month.
          KeepHeight(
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
                if (ref.watch(paymentTermsProvider).value?.isNotEmpty ?? false)
                  BalanceList(
                    vendorId: vendorId,
                    onOpen: (vendor) => context.pushNamed(
                      AppRoute.vendorAccount.name,
                      queryParameters: {AppRoute.idParameter: vendor.id},
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

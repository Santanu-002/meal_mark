import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/presentation/providers/greeting_provider.dart';
import 'package:meal_mark/features/home/presentation/widgets/home_notices.dart';
import 'package:meal_mark/features/home/presentation/widgets/overview_section.dart';
import 'package:meal_mark/features/home/presentation/widgets/sync_offer_opener.dart';
import 'package:meal_mark/features/home/presentation/widgets/today_section.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_filter.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';

/// Today's meals, ready to mark, the month so far and what is owed. Each part
/// watches only what it shows, so that this rebuilds only for a new greeting.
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

    return AppScaffold(
      title: ref.watch(greetingProvider),
      layout: AppScaffoldLayout.scroll,
      hasPadding: false,
      header: const VendorFilter(),
      actions: [
        AppIconButton(
          label: HomeStrings.settings,
          icon: AppIcons.settings,
          onPressed: () => context.pushNamed(AppRoute.settings.name),
        ),
      ],
      body: Padding(
        // The app bar or the filter already leaves space above.
        padding: AppScaffold.padding.copyWith(top: AppSpacing.sm),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.xl + AppSpacing.sm,
          children: [
            // The notices add their own gap, because often there are none.
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SyncOfferOpener(child: HomeNotices()),
                TodaySection(),
              ],
            ),
            OverviewSection(),
          ],
        ),
      ),
    );
  }
}

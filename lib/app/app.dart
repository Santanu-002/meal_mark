import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/app_router.dart';
import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/features/home/presentation/providers/guest_profile_trigger.dart';
import 'package:meal_mark/features/home/presentation/providers/picture_sync_trigger.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

class MealMarkApp extends ConsumerWidget {
  const MealMarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps marking meals on every screen.
    ref
      ..listen(autoMarkProvider, (_, _) {})
      // Keeps syncing on every screen, and once the app is closed.
      ..listen(syncWorkerProvider, (_, _) {})
      ..listen(syncJobProvider, (_, _) {})
      ..listen(guestProfileTriggerProvider, (_, _) {})
      ..listen(pictureSyncTriggerProvider, (_, _) {})
      // Tells the user once they are marked, and shows that day if they ask.
      ..listen(markNoticeProvider, (_, _) {})
      ..listen(openedNoticeProvider, (_, opened) {
        if (opened case AsyncData(value: final date)) {
          final router = ref.read(goRouterProvider);
          // One page for all of them, so that Back leaves it at once.
          final open = router.state.name == AppRoute.day.name
              ? router.pushReplacementNamed
              : router.pushNamed;
          open(
            AppRoute.day.name,
            pathParameters: {AppRoute.dateParameter: date.isoDate},
          );
        }
      });

    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: ref.watch(goRouterProvider),
    );
  }
}

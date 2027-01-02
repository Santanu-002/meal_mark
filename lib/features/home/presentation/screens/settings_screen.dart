import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/account_tile.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/presentation/providers/settings_banner_notifier.dart';
import 'package:meal_mark/features/home/presentation/widgets/about_section.dart';
import 'package:meal_mark/features/home/presentation/widgets/banner_carousel.dart';
import 'package:meal_mark/features/home/presentation/widgets/settings_banner_card.dart';
import 'package:meal_mark/features/home/presentation/widgets/settings_footer.dart';
import 'package:meal_mark/features/home/presentation/widgets/settings_tile.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_text.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_header.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_text.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banners = ref.watch(settingsBannerProvider);

    return AppScaffold(
      title: HomeStrings.settings,
      layout: AppScaffoldLayout.scroll,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          const ProfileHeader(),
          if (banners.isNotEmpty)
            BannerCarousel([
              for (final banner in banners)
                SettingsBannerCard(banner, key: ValueKey(banner)),
            ]),
          const AppTileGroup(
            title: HomeStrings.yourMeals,
            tiles: [
              SettingsTile(
                icon: AppIcons.meals,
                label: MealsStrings.meals,
                route: AppRoute.meals,
              ),
              SettingsTile(
                icon: AppIcons.vendors,
                label: MealsStrings.providers,
                route: AppRoute.vendors,
              ),
              SettingsTile(
                icon: AppIcons.daysOff,
                label: DaysOffStrings.daysOff,
                route: AppRoute.daysOff,
              ),
            ],
          ),
          const AppTileGroup(
            title: HomeStrings.preferences,
            tiles: [
              SettingsTile(
                icon: AppIcons.marking,
                label: MarkingStrings.settings,
                route: AppRoute.marking,
                subtitle: MarkingText(),
              ),
              SettingsTile(
                icon: AppIcons.calendar,
                label: MealsStrings.calendar,
                route: AppRoute.calendarSettings,
              ),
            ],
          ),
          AppTileGroup(
            title: HomeStrings.account,
            tiles: [
              const SettingsTile(
                icon: AppIcons.sync,
                label: SyncStrings.title,
                route: AppRoute.sync,
                subtitle: SyncStatusText(),
              ),
              AccountTile(
                // Sends what is waiting, then keeps this device's data as guest
                // data while unbinding the remote account.
                beforeSignOut: () async {
                  // Read first, as the user may leave this page meanwhile.
                  final sync = ref.read(syncWorkerProvider.notifier);
                  final profile = ref.read(profileSyncProvider.notifier);
                  final picture = ref.read(pictureSyncProvider.notifier);
                  final meals = ref.read(guestMealsProvider.notifier);
                  await sync.sendWaiting();
                  await profile.copyToGuest();
                  await picture.copyToGuest();
                  await meals.moveToGuest();
                },
              ),
            ],
          ),
          const AboutSection(),
          const SettingsFooter(),
        ],
      ),
    );
  }
}

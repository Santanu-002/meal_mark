import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/account_tile.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/presentation/providers/settings_banner_notifier.dart';
import 'package:meal_mark/features/home/presentation/widgets/app_version_text.dart';
import 'package:meal_mark/features/home/presentation/widgets/settings_banner_card.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_text.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_header.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_text.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banner = ref.watch(settingsBannerProvider);

    return AppScaffold(
      title: HomeStrings.settings,
      layout: AppScaffoldLayout.scroll,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          const ProfileHeader(),
          if (banner != null) SettingsBannerCard(banner),
          const AppTileGroup(
            title: HomeStrings.yourMeals,
            tiles: [
              _SettingsTile(
                icon: Icons.restaurant_rounded,
                label: MealsStrings.meals,
                route: AppRoute.meals,
              ),
              _SettingsTile(
                icon: Icons.storefront_rounded,
                label: MealsStrings.providers,
                route: AppRoute.vendors,
              ),
              _SettingsTile(
                icon: Icons.event_busy_rounded,
                label: DaysOffStrings.daysOff,
                route: AppRoute.daysOff,
              ),
            ],
          ),
          const AppTileGroup(
            title: HomeStrings.preferences,
            tiles: [
              _SettingsTile(
                icon: Icons.task_alt_rounded,
                label: MarkingStrings.settings,
                route: AppRoute.marking,
                subtitle: MarkingText(),
              ),
              _SettingsTile(
                icon: Icons.calendar_month_rounded,
                label: MealsStrings.calendar,
                route: AppRoute.calendarSettings,
              ),
            ],
          ),
          AppTileGroup(
            title: HomeStrings.account,
            tiles: [
              const _SettingsTile(
                icon: Icons.cloud_sync_rounded,
                label: SyncStrings.title,
                route: AppRoute.sync,
                subtitle: SyncStatusText(),
              ),
              // The banner has its own button.
              if (banner != SettingsBanner.signIn)
                AccountTile(
                  // Sends what is waiting, if there is time.
                  beforeSignOut: ref
                      .read(syncWorkerProvider.notifier)
                      .sendWaiting,
                ),
            ],
          ),
          const AppVersionText(),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.route,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final AppRoute route;
  final Widget? subtitle;

  @override
  Widget build(BuildContext context) => AppTile(
    leading: Icon(icon),
    title: label,
    subtitle: subtitle,
    onTap: () => context.pushNamed(route.name),
  );
}

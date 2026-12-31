import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/account_button.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_text.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_sheet.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_text.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AppScaffold(
    title: HomeStrings.settings,
    layout: AppScaffoldLayout.scroll,
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        _NameTile(),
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
          icon: Icons.task_alt_rounded,
          label: MarkingStrings.settings,
          route: AppRoute.marking,
          subtitle: MarkingText(),
        ),
        _SettingsTile(
          icon: Icons.event_busy_rounded,
          label: DaysOffStrings.daysOff,
          route: AppRoute.daysOff,
        ),
        _SettingsTile(
          icon: Icons.calendar_month_rounded,
          label: MealsStrings.calendar,
          route: AppRoute.calendarSettings,
        ),
        _SettingsTile(
          icon: Icons.cloud_sync_rounded,
          label: SyncStrings.title,
          route: AppRoute.sync,
          subtitle: SyncStatusText(),
        ),
        SizedBox(height: AppSpacing.md),
        _AccountButton(),
      ],
    ),
  );
}

/// Sends what is waiting before the user signs out, if there is time.
class _AccountButton extends ConsumerWidget {
  const _AccountButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) => AccountButton(
    beforeSignOut: ref.read(syncWorkerProvider.notifier).sendWaiting,
  );
}

class _NameTile extends ConsumerWidget {
  const _NameTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(profileProvider).value?.displayName;

    return AppCardTile(
      leading: const Icon(Icons.person_rounded),
      title: ProfileStrings.nameLabel,
      subtitle: name == null ? null : Text(name),
      onTap: () => showAppSheet(context, const NameSheet()),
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
  Widget build(BuildContext context) => AppCardTile(
    leading: Icon(icon),
    title: label,
    subtitle: subtitle,
    onTap: () => context.pushNamed(route.name),
  );
}

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/account_button.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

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
        _SettingsTile(
          icon: Icons.calendar_month_rounded,
          label: MealsStrings.calendar,
          route: AppRoute.calendarSettings,
        ),
        SizedBox(height: AppSpacing.md),
        AccountButton(),
      ],
    ),
  );
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.route,
  });

  final IconData icon;
  final String label;
  final AppRoute route;

  @override
  Widget build(BuildContext context) => AppCardTile(
    leading: Icon(icon),
    title: label,
    onTap: () => context.pushNamed(route.name),
  );
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/presentation/providers/settings_banner_notifier.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notification_permission_dialog.dart';

/// Offers what [banner] is about, until the user closes it.
class SettingsBannerCard extends ConsumerWidget {
  const SettingsBannerCard(this.banner, {super.key});

  final SettingsBanner banner;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppMessageCard(
    title: HomeStrings.bannerTitleOf(banner),
    message: HomeStrings.bannerMessageOf(banner),
    onClose: ref.read(settingsBannerProvider.notifier).close,
    actions: [
      switch (banner) {
        SettingsBanner.signIn => const GoogleSignInButton(),
        SettingsBanner.notifications => const _NotifyButton(),
      },
    ],
  );
}

class _NotifyButton extends ConsumerWidget {
  const _NotifyButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(mealEditorProvider);

    return AppButton(
      label: HomeStrings.turnOnNotifications,
      isLoading: ref.watch(mealEditorProvider).isLoading,
      onPressed: () async {
        final isAllowed = await requestNotifications(context, ref);
        if (!isAllowed || !context.mounted) return;
        await ref.read(mealEditorProvider.notifier).notifyOfAll();
      },
    );
  }
}

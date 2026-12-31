import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_in_banner.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/presentation/providers/settings_banner_notifier.dart';
import 'package:meal_mark/features/home/presentation/widgets/turn_on_notifications_button.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_banner.dart';

/// Offers what [banner] is about, until the user closes it.
class SettingsBannerCard extends ConsumerWidget {
  const SettingsBannerCard(this.banner, {super.key});

  final SettingsBanner banner;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void close() => ref.read(settingsBannerProvider.notifier).close(banner);

    return switch (banner) {
      SettingsBanner.signIn => SignInBanner(onClose: close),
      SettingsBanner.sync => SyncBanner(onClose: close),
      SettingsBanner.notifications => AppMessageCard(
        title: HomeStrings.notificationsTitle,
        message: HomeStrings.notificationsMessage,
        onClose: close,
        actions: const [TurnOnNotificationsButton()],
      ),
    };
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// The banners at the top of the settings that the user has not just closed.
/// It looks again each time the page opens.
final settingsBannerProvider =
    NotifierProvider.autoDispose<SettingsBannerNotifier, List<SettingsBanner>>(
      SettingsBannerNotifier.new,
    );

class SettingsBannerNotifier extends Notifier<List<SettingsBanner>> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  List<SettingsBanner> build() {
    final now = DateTime.now();
    final launch = _repository.launch;
    final candidates = [
      if (ref.watch(sessionProvider) is Guest) SettingsBanner.signIn,
      if (ref.watch(offersSyncProvider)) SettingsBanner.sync,
      if (ref.watch(activeMealsProvider).any((meal) => meal.isAutomatic) &&
          !(ref.watch(notificationPermissionProvider).value ?? true))
        SettingsBanner.notifications,
    ];
    return [
      for (final banner in candidates)
        if (_repository.closingOf(banner)?.isOver(now, launch: launch) ?? true)
          banner,
    ];
  }

  Future<void> close(SettingsBanner banner) async {
    state = [
      for (final item in state)
        if (item != banner) item,
    ];
    await _repository.saveClosing(
      banner,
      BannerClosing(at: DateTime.now(), launch: _repository.launch),
    );
  }
}

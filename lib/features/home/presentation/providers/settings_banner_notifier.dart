import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// The banner at the top of the settings, if there is something to offer that
/// the user has not just closed. It looks again each time the page opens.
final settingsBannerProvider =
    NotifierProvider.autoDispose<SettingsBannerNotifier, SettingsBanner?>(
      SettingsBannerNotifier.new,
    );

class SettingsBannerNotifier extends Notifier<SettingsBanner?> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  SettingsBanner? build() {
    final banner = switch (ref.watch(sessionProvider)) {
      Guest() => SettingsBanner.signIn,
      SignedIn() when ref.watch(offersNotificationsProvider) =>
        SettingsBanner.notifications,
      _ => null,
    };
    if (banner == null) return null;

    final closing = _repository.closingOf(banner);
    final mayShow =
        closing?.isOver(DateTime.now(), launch: _repository.launch) ?? true;
    return mayShow ? banner : null;
  }

  Future<void> close() async {
    final banner = state;
    if (banner == null) return;

    state = null;
    await _repository.saveClosing(
      banner,
      BannerClosing(at: DateTime.now(), launch: _repository.launch),
    );
  }
}

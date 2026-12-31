import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show AppLifecycleListener;

import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// The notices on home that the user has not just closed, by the same rules as
/// the settings banners. It looks again each time they return to the app.
final openNoticesProvider =
    NotifierProvider.autoDispose<OpenNoticesNotifier, Set<HomeNotice>>(
      OpenNoticesNotifier.new,
    );

/// Whether to open the sync offer now.
final opensSyncOfferProvider = Provider.autoDispose<bool>(
  (ref) =>
      ref.watch(offersSyncProvider) &&
      ref.watch(openNoticesProvider).contains(HomeNotice.syncOffer),
);

class OpenNoticesNotifier extends Notifier<Set<HomeNotice>> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  Set<HomeNotice> build() {
    final lifecycle = AppLifecycleListener(onShow: ref.invalidateSelf);
    ref.onDispose(lifecycle.dispose);

    final now = DateTime.now();
    final launch = _repository.launch;
    return {
      for (final notice in HomeNotice.values)
        if (_repository.closingOfNotice(notice)?.isOver(now, launch: launch) ??
            true)
          notice,
    };
  }

  Future<void> close(HomeNotice notice) async {
    state = state.difference({notice});
    await _repository.saveNoticeClosing(
      notice,
      BannerClosing(at: DateTime.now(), launch: _repository.launch),
    );
  }
}

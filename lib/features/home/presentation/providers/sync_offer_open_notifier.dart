import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show AppLifecycleListener;

import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Whether to open the sync offer on home, by the same closing rules as the
/// settings banners. It looks again each time the user returns to the app.
final syncOfferOpenProvider =
    NotifierProvider.autoDispose<SyncOfferOpenNotifier, bool>(
      SyncOfferOpenNotifier.new,
    );

class SyncOfferOpenNotifier extends Notifier<bool> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  bool build() {
    final lifecycle = AppLifecycleListener(onShow: ref.invalidateSelf);
    ref.onDispose(lifecycle.dispose);
    if (!ref.watch(offersSyncProvider)) return false;

    final closing = _repository.syncOfferClosing;
    return closing?.isOver(DateTime.now(), launch: _repository.launch) ?? true;
  }

  Future<void> close() async {
    state = false;
    await _repository.closeSyncOffer(
      BannerClosing(at: DateTime.now(), launch: _repository.launch),
    );
  }
}

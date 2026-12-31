import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/home/domain/entities/banner_closing.dart';
import 'package:meal_mark/features/home/domain/repositories/settings_repository.dart';
import 'package:meal_mark/features/home/presentation/providers/home_di_providers.dart';

/// Whether the sync offer on home may show, by the same closing rules as the
/// settings banners.
final syncOfferOpenProvider =
    NotifierProvider.autoDispose<SyncOfferOpenNotifier, bool>(
      SyncOfferOpenNotifier.new,
    );

class SyncOfferOpenNotifier extends Notifier<bool> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  bool build() {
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

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync.dart';

/// Turns sync on, showing its own progress and errors.
class TurnOnSyncButton extends ConsumerWidget {
  const TurnOnSyncButton({this.isInSheet = false, super.key});

  /// Shows errors below, as a sheet covers the snack bar.
  final bool isInSheet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!isInSheet) ref.showErrorsOf(syncSettingsProvider);

    final button = AppButton(
      label: SyncStrings.turnOn,
      isLoading: ref.watch(syncSettingsProvider).isLoading,
      onPressed: () => turnOnSync(context, ref),
    );
    return isInSheet
        ? ErrorBelow(provider: syncSettingsProvider, child: button)
        : button;
  }
}

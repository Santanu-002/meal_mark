import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_repository.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Turns sync on. If this phone and the account both have meals, it first asks
/// which to use.
Future<void> turnOnSync(BuildContext context, WidgetRef ref) async {
  final settings = ref.read(syncSettingsProvider.notifier);
  final mustChoose = await settings.turnOn();
  if (!mustChoose || !context.mounted) return;

  final keep = await showAppSheet<MealsToKeep>(context, const _ChooseSheet());
  if (keep != null) await settings.turnOn(keep: keep);
}

class _ChooseSheet extends StatelessWidget {
  const _ChooseSheet();

  @override
  Widget build(BuildContext context) => AppSheet(
    title: SyncStrings.chooseTitle,
    subtitle: SyncStrings.chooseMessage,
    children: [
      AppButton(
        label: SyncStrings.useAccount,
        variant: AppButtonVariant.tonal,
        onPressed: () => context.navigator.pop(MealsToKeep.account),
      ),
      AppButton(
        label: SyncStrings.useDevice,
        variant: AppButtonVariant.tonal,
        onPressed: () => context.navigator.pop(MealsToKeep.device),
      ),
    ],
  );
}

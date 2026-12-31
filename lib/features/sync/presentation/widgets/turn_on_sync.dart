import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/choose_meals_sheet.dart';

/// Turns sync on. If this phone and the account both have meals, it first asks
/// which to keep.
Future<void> turnOnSync(BuildContext context, WidgetRef ref) async {
  final settings = ref.read(syncSettingsProvider.notifier);
  final mustChoose = await settings.turnOn();
  if (!mustChoose || !context.mounted) return;

  final keep = await showAppSheet<MealsToKeep>(
    context,
    const ChooseMealsSheet(),
  );
  if (keep != null) await settings.turnOn(keep: keep);
}

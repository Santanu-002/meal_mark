import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notification_permission_dialog.dart';

/// Makes every automatic meal notify when it is marked, once the phone allows
/// it.
class TurnOnNotificationsButton extends ConsumerWidget {
  const TurnOnNotificationsButton({super.key});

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

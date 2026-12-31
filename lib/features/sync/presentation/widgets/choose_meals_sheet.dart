import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_repository.dart';

/// Asks which meals to keep if the phone and the account both have some.
class ChooseMealsSheet extends StatelessWidget {
  const ChooseMealsSheet({super.key});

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

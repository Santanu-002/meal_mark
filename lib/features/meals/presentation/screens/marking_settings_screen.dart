import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_choice.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notifications_off_card.dart';

/// Settings for how all meals are marked, and whether the user hears of it.
class MarkingSettingsScreen extends ConsumerWidget {
  const MarkingSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(mealEditorProvider);
    final meals = ref.watch(activeMealsProvider);

    return AppScaffold(
      title: MarkingStrings.settings,
      layout: AppScaffoldLayout.scroll,
      hasSidePadding: false,
      body: AsyncView(
        value: ref.watch(mealsProvider),
        onRetry: () => ref.invalidate(mealsProvider),
        loading: const SidePadding(child: ListSkeleton()),
        builder: (_) => meals.isEmpty
            ? const SidePadding(child: Text(MarkingStrings.noMeals))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.lg,
                children: [
                  if (ref.watch(missesNotificationsProvider))
                    const SidePadding(child: NotificationsOffCard()),
                  SidePadding(
                    child: Text(
                      Marking.differs(meals)
                          ? MarkingStrings.differsHelp
                          : MarkingStrings.settingsHelp,
                    ),
                  ),
                  MarkingChoice(
                    marking: Marking.usualOf(meals),
                    isUndecided:
                        meals.distinctBy((meal) => meal.isAutomatic).length > 1,
                    onChanged: ref.read(mealEditorProvider.notifier).markAll,
                  ),
                ],
              ),
      ),
    );
  }
}

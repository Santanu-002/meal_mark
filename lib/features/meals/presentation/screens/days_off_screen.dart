import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_list.dart';

/// Settings for when meals are off.
class DaysOffScreen extends ConsumerWidget {
  const DaysOffScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref
      ..showErrorsOf(holidayProvider)
      ..showErrorsOf(markProvider);
    final notifier = ref.read(holidayProvider.notifier);

    return AppScaffold(
      title: DaysOffStrings.daysOff,
      layout: AppScaffoldLayout.scroll,
      body: AsyncView(
        value: ref.watch(holidayRulesProvider),
        onRetry: () => ref.invalidate(holidayRulesProvider),
        builder: (rules) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            if (rules.isEmpty) const Text(DaysOffStrings.none),
            HolidayList(
              rules: rules,
              meals: ref.watch(activeMealsProvider),
              vendors: ref.watch(activeVendorsProvider),
              onSaved: (rule) async {
                final isSaved = await notifier.save(rule);
                if (isSaved && context.mounted) {
                  await _offerToSkip(context, ref, rule);
                }
              },
              onRemoved: (rule) => notifier.remove(rule.id),
            ),
          ],
        ),
      ),
    );
  }

  /// For someone who was away and only says so now.
  Future<void> _offerToSkip(
    BuildContext context,
    WidgetRef ref,
    HolidayRule rule,
  ) async {
    final notifier = ref.read(markProvider.notifier);
    final marks = await notifier.automaticMarksOf(rule);
    if (marks.isEmpty || !context.mounted) return;

    final isConfirmed = await showConfirmDialog(
      context,
      title: DaysOffStrings.skipTitle,
      message: DaysOffStrings.skipMessage(marks.length),
      confirmLabel: DaysOffStrings.skip,
    );
    if (!isConfirmed) return;
    await notifier.skip(
      marks,
      reason: rule.isForAll ? ChangeReason.away : null,
    );
  }
}

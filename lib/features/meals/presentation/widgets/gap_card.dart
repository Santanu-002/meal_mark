import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/gap_sheet.dart';

/// After a long time without the app, asks whether its meals were eaten.
class GapCard extends ConsumerWidget {
  const GapCard(this.marks, {required this.onClose, super.key});

  /// Not empty, oldest first.
  final List<MealMark> marks;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = context.localizations;
    final notifier = ref.read(markProvider.notifier);
    final isLoading = ref.watch(markProvider).isLoading;

    return AppMessageCard(
      title: MarkingStrings.gapTitle,
      message: MarkingStrings.gapMessage(
        marks.length,
        localizations.formatShortMonthDay(marks.first.date),
        localizations.formatShortMonthDay(marks.last.date),
      ),
      onClose: onClose,
      actions: [
        AppButton(
          label: MarkingStrings.ateAsUsual,
          isLoading: isLoading,
          onPressed: () => notifier.confirm(
            marks,
            eatenOn: marks.map((mark) => mark.date).toSet(),
          ),
        ),
        AppButtonRow(
          primary: AppButton(
            label: MarkingStrings.wasAway,
            variant: AppButtonVariant.tonal,
            onPressed: isLoading
                ? null
                : () => notifier.skip(marks, reason: ChangeReason.away),
          ),
          secondary: AppButton(
            label: MarkingStrings.chooseDays,
            variant: AppButtonVariant.soft,
            onPressed: isLoading
                ? null
                : () => showAppSheet(context, GapSheet(marks)),
          ),
        ),
      ],
    );
  }
}

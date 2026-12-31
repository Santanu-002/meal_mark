import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Chooses on which days the unconfirmed [marks] were eaten.
class GapSheet extends ConsumerStatefulWidget {
  const GapSheet(this.marks, {super.key});

  final List<MealMark> marks;

  @override
  ConsumerState<GapSheet> createState() => _GapSheetState();
}

class _GapSheetState extends ConsumerState<GapSheet> {
  late final _days = widget.marks.groupBy((mark) => mark.date);
  late final _eatenOn = _days.keys.toSet();

  Future<void> _save() async {
    final navigator = context.navigator;
    final isSaved = await ref
        .read(markProvider.notifier)
        .confirm(widget.marks, eatenOn: _eatenOn);
    if (isSaved) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = context.localizations;
    final names = {
      for (final meal in ref.watch(mealsProvider).value ?? const <Meal>[])
        meal.id: meal.name,
    };

    return AppSheet(
      title: MarkingStrings.chooseDaysTitle,
      hasSidePadding: false,
      children: [
        Column(
          children: [
            for (final MapEntry(key: date, value: marks) in _days.entries)
              AppSwitchField(
                label: localizations.formatMediumDate(date),
                help: marks.map((mark) => names[mark.mealId]).join(', '),
                value: _eatenOn.contains(date),
                onChanged: (isEaten) => setState(
                  () => isEaten ? _eatenOn.add(date) : _eatenOn.remove(date),
                ),
              ),
          ],
        ),
        SidePadding(
          child: AppButton(
            label: AppStrings.save,
            isLoading: ref.watch(markProvider).isLoading,
            onPressed: _save,
          ),
        ),
      ],
    );
  }
}

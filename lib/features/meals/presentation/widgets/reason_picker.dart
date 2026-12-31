import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';

/// Why a mark changed. The note is only for [ChangeReason.other].
typedef Reason = ({ChangeReason? reason, String? note});

/// Offers common reasons for a change. The user can ignore it.
class ReasonPicker extends StatelessWidget {
  const ReasonPicker({
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final List<ChangeReason> options;
  final Reason value;
  final ValueChanged<Reason> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [
      LabeledField(
        label: MealsStrings.reasonTitle,
        child: Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final reason in options)
              AppChoiceChip(
                label: MealsStrings.reasonOf(reason),
                isSelected: reason == value.reason,
                onSelected: (isSelected) =>
                    onChanged((reason: isSelected ? reason : null, note: null)),
              ),
          ],
        ),
      ),
      if (value.reason == ChangeReason.other)
        AppTextField(
          label: MealsStrings.reasonNote,
          hint: MealsStrings.reasonHint,
          initialValue: value.note,
          maxLength: MarkChange.maxNoteLength,
          textInputAction: TextInputAction.done,
          onChanged: (note) => onChanged((
            reason: ChangeReason.other,
            note: note.isBlank ? null : note.trim(),
          )),
        ),
    ],
  );
}

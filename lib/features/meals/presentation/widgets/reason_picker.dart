import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Offers common reasons for a change. The user can ignore it.
class ReasonPicker extends ConsumerWidget {
  const ReasonPicker(this.change, {super.key});

  final MarkChange change;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void save(ChangeReason? reason, {String? note}) => ref
        .read(markProvider.notifier)
        .saveReason(change.id, reason, note: note);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        LabeledField(
          label: MealsStrings.reasonTitle,
          child: Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final reason in ChangeReason.optionsFor(change.mark.status))
                ChoiceChip(
                  label: Text(MealsStrings.reasonOf(reason)),
                  selected: reason == change.reason,
                  onSelected: (isSelected) => save(isSelected ? reason : null),
                ),
            ],
          ),
        ),
        if (change.reason == ChangeReason.other)
          _NoteField(
            note: change.note,
            onSaved: (note) => save(ChangeReason.other, note: note),
          ),
      ],
    );
  }
}

class _NoteField extends StatefulWidget {
  const _NoteField({required this.note, required this.onSaved});

  final String? note;
  final ValueChanged<String?> onSaved;

  @override
  State<_NoteField> createState() => _NoteFieldState();
}

class _NoteFieldState extends State<_NoteField> {
  late final _note = TextEditingController(text: widget.note);

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _save() {
    FocusScope.of(context).unfocus();
    final note = _note.text.trim();
    widget.onSaved(note.isBlank ? null : note);
  }

  @override
  Widget build(BuildContext context) => Form(
    child: AppTextField(
      label: MealsStrings.reasonNote,
      hint: MealsStrings.reasonHint,
      controller: _note,
      maxLength: MarkChange.maxNoteLength,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _save(),
      suffix: IconButton(
        tooltip: MealsStrings.saveReason,
        icon: const Icon(Icons.check_rounded),
        onPressed: _save,
      ),
    ),
  );
}

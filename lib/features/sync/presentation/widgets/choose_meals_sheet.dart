import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meals_to_keep_field.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';

/// Asks which meals to keep if the phone and the account both have some. Closes
/// with the answer.
class ChooseMealsSheet extends StatefulWidget {
  const ChooseMealsSheet({super.key});

  @override
  State<ChooseMealsSheet> createState() => _ChooseMealsSheetState();
}

class _ChooseMealsSheetState extends State<ChooseMealsSheet> {
  final _form = GlobalKey<FormState>();
  MealsToKeep? _keep;

  Future<void> _submit() async {
    final isValid = _form.validate();
    final keep = _keep;
    if (!isValid || keep == null) return;
    final isConfirmed = await confirmMealsToKeep(context, keep);
    if (isConfirmed && mounted) context.navigator.pop(keep);
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    title: MealsStrings.keepTitle,
    subtitle: MealsStrings.keepMessage,
    children: [
      Form(
        key: _form,
        child: MealsToKeepField(
          value: _keep,
          onChanged: (keep) => setState(() => _keep = keep),
        ),
      ),
      AppButton(label: SyncStrings.continueLabel, onPressed: _submit),
    ],
  );
}

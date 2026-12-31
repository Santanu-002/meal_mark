import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

/// Asks what a plate cost this time. Closes with the price in paise.
class PlatePriceDialog extends StatefulWidget {
  const PlatePriceDialog(this.paise, {super.key});

  final int paise;

  @override
  State<PlatePriceDialog> createState() => _PlatePriceDialogState();
}

class _PlatePriceDialogState extends State<PlatePriceDialog> {
  final _form = GlobalKey<FormState>();
  late int? _paise = widget.paise;

  @override
  Widget build(BuildContext context) => AppDialog(
    title: MealsStrings.changePrice,
    content: Form(
      key: _form,
      child: AppMoneyField(
        label: MealsStrings.platePrice,
        initialPaise: _paise,
        canBeZero: true,
        autofocus: true,
        onChanged: (paise) => _paise = paise,
      ),
    ),
    confirmLabel: AppStrings.save,
    onConfirm: () {
      if (_form.validate()) context.navigator.pop(_paise);
    },
  );
}

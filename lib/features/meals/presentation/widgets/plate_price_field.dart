import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

/// Changes what one meal cost.
class PlatePriceField extends StatelessWidget {
  const PlatePriceField({
    required this.paise,
    required this.onChanged,
    super.key,
  });

  final int paise;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => AppPickerField(
    label: MealsStrings.platePrice,
    value: paise,
    hint: AppStrings.select,
    icon: Icons.edit_rounded,
    format: (paise) => paise.asRupees,
    pick: () =>
        showDialog<int>(context: context, builder: (_) => _PriceDialog(paise)),
    onChanged: onChanged,
  );
}

class _PriceDialog extends StatefulWidget {
  const _PriceDialog(this.paise);

  final int paise;

  @override
  State<_PriceDialog> createState() => _PriceDialogState();
}

class _PriceDialogState extends State<_PriceDialog> {
  final _form = GlobalKey<FormState>();
  late int? _paise = widget.paise;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text(MealsStrings.changePrice),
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
    actions: [
      AppButton(
        label: AppStrings.cancel,
        variant: AppButtonVariant.text,
        onPressed: () => Navigator.pop(context),
      ),
      AppButton(
        label: MealsStrings.save,
        variant: AppButtonVariant.text,
        onPressed: () {
          if (_form.validate()) Navigator.pop(context, _paise);
        },
      ),
    ],
  );
}

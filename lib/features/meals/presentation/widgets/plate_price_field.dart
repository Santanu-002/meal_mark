import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plate_price_dialog.dart';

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
    icon: AppIcons.edit,
    format: (paise) => paise.asRupees,
    pick: () => showAppDialog<int>(context, PlatePriceDialog(paise)),
    onChanged: onChanged,
  );
}

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/domain/menu_day.dart';

/// Asks for the dish and price of a weekday, and puts them in [day].
class MenuDayFields extends StatelessWidget {
  const MenuDayFields({
    required this.label,
    required this.day,
    required this.onChanged,
    super.key,
  });

  final String label;
  final MenuDay day;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    // Every day has the same two fields.
    container: true,
    explicitChildNodes: true,
    label: label,
    child: SideBySide(
      first: AppTextField(
        label: label,
        hint: MenuStrings.dishHint,
        initialValue: day.dishText,
        maxLength: VendorPrice.maxDishLength,
        textInputAction: TextInputAction.next,
        onChanged: (dish) {
          day.dishText = dish;
          onChanged();
        },
      ),
      second: AppMoneyField(
        label: MenuStrings.price,
        initialPaise: day.pricePaise,
        isRequired: day.dish != null,
        canBeZero: true,
        onChanged: (paise) {
          day.pricePaise = paise;
          onChanged();
        },
      ),
    ),
  );
}

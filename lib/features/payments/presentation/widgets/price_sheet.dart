import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';

/// Adds a price that starts on a date, or edits [price].
class PriceSheet extends StatefulWidget {
  const PriceSheet({
    required this.vendorId,
    required this.meals,
    required this.today,
    required this.onSaved,
    required this.onRemoved,
    this.price,
    super.key,
  });

  final String vendorId;

  /// Including those that were removed, which may still have a price.
  final List<Meal> meals;
  final DateTime today;
  final ValueChanged<VendorPrice> onSaved;
  final ValueChanged<VendorPrice> onRemoved;
  final VendorPrice? price;

  @override
  State<PriceSheet> createState() => _PriceSheetState();
}

class _PriceSheetState extends State<PriceSheet> {
  final _form = GlobalKey<FormState>();
  late int? _paise = widget.price?.pricePaise;
  late DateTime? _startsOn = widget.price?.startsOn;
  late String? _mealId = widget.price?.mealId;

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(
      VendorPrice(
        id: widget.price?.id ?? const Uuid().v4(),
        vendorId: widget.vendorId,
        mealId: _mealId,
        startsOn: _startsOn!,
        pricePaise: _paise!,
      ),
    );
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final price = widget.price;
    final meals = [
      for (final meal in widget.meals)
        if (!meal.isArchived || meal.id == _mealId) meal,
    ];
    final earliest = widget.today.monthAfter(-12);

    return AppSheet(
      title: price == null
          ? PaymentsStrings.addPrice
          : PaymentsStrings.editPrice,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              SideBySide(
                first: AppMoneyField(
                  label: MealsStrings.platePrice,
                  initialPaise: _paise,
                  canBeZero: true,
                  onChanged: (paise) => _paise = paise,
                ),
                second: AppDateField(
                  label: PaymentsStrings.startsOn,
                  value: _startsOn,
                  firstDate: price?.startsOn.isBefore(earliest) ?? false
                      ? price!.startsOn
                      : earliest,
                  lastDate: widget.today.monthAfter(12),
                  validator: AppDateField.required,
                  onChanged: (date) => setState(() => _startsOn = date),
                ),
              ),
              if (meals.length > 1)
                AppDropdown<Meal?>(
                  label: PaymentsStrings.pricedMeal,
                  value: meals.firstOrNullWhere((meal) => meal.id == _mealId),
                  options: [null, ...meals],
                  labelOf: (meal) => meal?.name ?? PaymentsStrings.allMeals,
                  onChanged: (meal) => setState(() => _mealId = meal?.id),
                ),
            ],
          ),
        ),
        EditActions(
          onSave: _save,
          onRemove: price == null ? null : () => widget.onRemoved(price),
          removeTitle: PaymentsStrings.removePriceTitle,
          removeMessage: PaymentsStrings.removePriceMessage,
        ),
      ],
    );
  }
}

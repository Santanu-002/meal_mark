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
import 'package:meal_mark/features/payments/domain/ledger.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';

/// Adds a price that starts on a date, or edits [price].
class PriceSheet extends StatefulWidget {
  const PriceSheet({
    required this.vendorId,
    required this.meals,
    required this.today,
    required this.effectOf,
    required this.onSaved,
    required this.onRemoved,
    this.price,
    super.key,
  });

  final String vendorId;

  /// Including those that were removed, which may still have a price.
  final List<Meal> meals;
  final DateTime today;

  /// What the prices would change about the meals so far.
  final PriceEffect? Function(List<VendorPrice> prices) effectOf;
  final ValueChanged<VendorPrice> onSaved;
  final VoidCallback onRemoved;
  final VendorPrice? price;

  @override
  State<PriceSheet> createState() => _PriceSheetState();
}

class _PriceSheetState extends State<PriceSheet> {
  final _form = GlobalKey<FormState>();
  late int? _paise = widget.price?.pricePaise;
  late DateTime? _startsOn = widget.price?.startsOn;
  late String? _mealId = widget.price?.mealId;

  /// Null while something is missing.
  VendorPrice? get _price => switch ((_startsOn, _paise)) {
    (final startsOn?, final paise?) => VendorPrice(
      id: widget.price?.id ?? const Uuid().v4(),
      vendorId: widget.vendorId,
      mealId: _mealId,
      startsOn: startsOn,
      endsOn: switch (widget.price?.endsOn) {
        final endsOn? when !endsOn.isBefore(startsOn) => endsOn,
        _ => null,
      },
      pricePaise: paise,
    ),
    _ => null,
  };

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_price!);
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
                  onChanged: (paise) => setState(() => _paise = paise),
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
        PriceEffectText(switch (_price) {
          final price? => widget.effectOf([price]),
          null => null,
        }),
        EditActions(
          onSave: _save,
          onRemove: price == null ? null : widget.onRemoved,
          removeTitle: PaymentsStrings.removePriceTitle,
          removeMessage: PaymentsStrings.removePriceMessage,
        ),
      ],
    );
  }
}

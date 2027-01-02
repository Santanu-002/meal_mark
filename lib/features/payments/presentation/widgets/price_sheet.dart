import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';
import 'package:meal_mark/features/payments/presentation/widgets/priced_meal_dropdown.dart';

/// Adds a price that starts on a date, or edits one.
class PriceSheet extends StatefulWidget {
  const PriceSheet({
    required this.change,
    required this.meals,
    required this.onSaved,
    required this.onRemoved,
    super.key,
  });

  final PriceChange change;

  /// Including those that were removed, which may still have a price.
  final List<Meal> meals;
  final ValueChanged<VendorPrice> onSaved;
  final VoidCallback onRemoved;

  @override
  State<PriceSheet> createState() => _PriceSheetState();
}

class _PriceSheetState extends State<PriceSheet> {
  final _form = GlobalKey<FormState>();
  late final _old = widget.change.old.firstOrNull;
  late int? _paise = _old?.pricePaise;
  late DateTime? _startsOn = _old?.startsOn;
  late String? _mealId = _old?.mealId;

  /// Null while something is missing.
  VendorPrice? get _price => switch ((_startsOn, _paise)) {
    (final startsOn?, final paise?) => VendorPrice(
      id: _old?.id ?? const Uuid().v4(),
      vendorId: widget.change.terms.vendorId,
      mealId: _mealId,
      startsOn: startsOn,
      endsOn: switch (_old?.endsOn) {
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
    final PriceChange(:today, :earliest, :previewOf) = widget.change;
    final isNew = _old == null;
    final isEarlier = _old?.startsOn.isBefore(earliest) ?? false;
    final effect = switch (_price) {
      final price? => MenuStrings.previewOf(previewOf([price])),
      null => null,
    };

    return AppSheet(
      title: isNew ? PaymentsStrings.addPrice : PaymentsStrings.editPrice,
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
                  isEnabled: !isEarlier,
                  firstDate: earliest,
                  lastDate: today
                      .orLater(earliest)
                      .monthAfter(PaymentSetup.maxMonths),
                  validator: AppDateField.required,
                  onChanged: (date) => setState(() => _startsOn = date),
                ),
              ),
              if (widget.meals.length > 1)
                PricedMealDropdown(
                  meals: widget.meals,
                  mealId: _mealId,
                  onChanged: (mealId) => setState(() => _mealId = mealId),
                ),
            ],
          ),
        ),
        if (effect != null) PriceEffectText(effect),
        EditActions(
          onSave: _save,
          onRemove: isNew ? null : widget.onRemoved,
          removeTitle: PaymentsStrings.removePriceTitle,
          removeMessage: PaymentsStrings.removePriceMessage,
        ),
      ],
    );
  }
}

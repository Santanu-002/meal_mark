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
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';
import 'package:meal_mark/features/payments/presentation/widgets/priced_meal_dropdown.dart';

/// Adds a price that starts on a date, or edits [price].
class PriceSheet extends StatefulWidget {
  const PriceSheet({
    required this.vendorId,
    required this.meals,
    required this.today,
    required this.earliest,
    required this.previewOf,
    required this.onSaved,
    required this.onRemoved,
    this.price,
    super.key,
  });

  final String vendorId;

  /// Including those that were removed, which may still have a price.
  final List<Meal> meals;
  final DateTime today;

  /// The first date it can start. One from before it stays on its dates,
  /// because the vendor charged in another way after that.
  final DateTime earliest;

  /// What saving the prices would do.
  final PricePreview Function(List<VendorPrice> prices) previewOf;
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
    final isEarlier = price?.startsOn.isBefore(widget.earliest) ?? false;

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
                  isEnabled: !isEarlier,
                  firstDate: widget.earliest,
                  lastDate: widget.today
                      .orLater(widget.earliest)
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
        ?PriceEffectText.of(switch (_price) {
          final price? => widget.previewOf([price]),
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

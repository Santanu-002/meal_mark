import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';

/// Asks how a vendor charges and how much, or copies it from another vendor.
class ChargingFields extends StatefulWidget {
  const ChargingFields({
    required this.setup,
    required this.original,
    required this.others,
    required this.today,
    required this.isNew,
    required this.onChanged,
    super.key,
  });

  final PaymentSetup setup;

  /// The answers before any change.
  final PaymentSetup original;

  /// The answers about other vendors, by name, to copy from.
  final Map<String, PaymentSetup> others;
  final DateTime today;

  /// Whether the vendor was not paid through the app before.
  final bool isNew;
  final ValueChanged<PaymentSetup> onChanged;

  @override
  State<ChargingFields> createState() => _ChargingFieldsState();
}

class _ChargingFieldsState extends State<ChargingFields> {
  /// A new one makes the amount field show the amount of the setup again.
  var _amountKey = UniqueKey();

  void _changeWithAmount(PaymentSetup setup) {
    setState(() => _amountKey = UniqueKey());
    widget.onChanged(setup);
  }

  @override
  Widget build(BuildContext context) {
    final ChargingFields(:setup, :original, :others, :isNew) = widget;
    final isFixed = setup.isFixed;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        if (others.isNotEmpty)
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final MapEntry(key: name, value: other) in others.entries)
                AppActionChip(
                  icon: AppIcons.copy,
                  label: PaymentsStrings.sameAs(name),
                  onPressed: () => _changeWithAmount(setup.like(other)),
                ),
            ],
          ),
        AppDropdown(
          label: PaymentsStrings.charging,
          value: setup.charging,
          options: Charging.values,
          labelOf: PaymentsStrings.chargingOf,
          onChanged: (charging) => _changeWithAmount(
            setup.charged(charging, original, widget.today),
          ),
        ),
        // The prices of plates have their own list later.
        if (isNew || isFixed || original.isFixed)
          AppMoneyField(
            key: _amountKey,
            label: isFixed
                ? PaymentsStrings.billAmount
                : MealsStrings.platePrice,
            // Without one, plates would stay free after a fixed amount.
            isRequired: isFixed || !isNew,
            helper: isFixed || !isNew ? null : PaymentsStrings.platePriceHelp,
            initialPaise: setup.pricePaise,
            onChanged: (paise) =>
                widget.onChanged(setup.copyWith(pricePaise: paise)),
          ),
      ],
    );
  }
}

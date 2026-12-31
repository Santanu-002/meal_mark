import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/presentation/widgets/edit_actions.dart';
import 'package:meal_mark/features/payments/constants/payment_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/presentation/widgets/cycle_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/paid_fields.dart';

/// The page that asks how a vendor is paid.
class PaymentForm extends StatefulWidget {
  const PaymentForm({
    required this.vendorName,
    required this.setup,
    required this.today,
    required this.onSaved,
    required this.onRemoved,
    this.isNew = true,
    this.asksCountFrom = false,
    this.others = const {},
    super.key,
  });

  final String vendorName;

  /// The answers to start with.
  final PaymentSetup setup;
  final DateTime today;
  final ValueChanged<PaymentSetup> onSaved;

  /// Null if there is nothing to remove yet.
  final VoidCallback? onRemoved;

  /// Whether to ask what was paid before. Later, there are entries for it.
  final bool isNew;

  /// Whether meals of earlier dates are marked already.
  final bool asksCountFrom;

  /// The answers about other vendors, by name, to copy from.
  final Map<String, PaymentSetup> others;

  @override
  State<PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends State<PaymentForm> {
  final _form = GlobalKey<FormState>();

  // These stay the same while the page closes after saving.
  late final _isNew = widget.isNew;
  late final _original = widget.setup;
  late PaymentSetup _setup = widget.setup;

  /// A new one makes the amount field show the amount of [_setup] again.
  var _amountKey = UniqueKey();

  void _change(PaymentSetup setup) => setState(() => _setup = setup);

  void _changeWithAmount(PaymentSetup setup) {
    _amountKey = UniqueKey();
    _change(setup);
  }

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_setup);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isFixed = _setup.isFixed;

    return AppScaffold(
      title: widget.vendorName,
      layout: AppScaffoldLayout.scroll,
      footer: EditActions(
        onSave: _save,
        onRemove: widget.onRemoved,
        removeTitle: PaymentStrings.stopTitle,
        removeMessage: PaymentStrings.stopMessage,
      ),
      body: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            if (widget.others.isNotEmpty)
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final MapEntry(key: name, value: other)
                      in widget.others.entries)
                    AppActionChip(
                      icon: Icons.copy_rounded,
                      label: PaymentStrings.sameAs(name),
                      onPressed: () => _changeWithAmount(_setup.like(other)),
                    ),
                ],
              ),
            AppDropdown(
              label: PaymentStrings.charging,
              value: _setup.charging,
              options: Charging.values,
              labelOf: PaymentStrings.chargingOf,
              onChanged: (charging) => _changeWithAmount(
                _setup.charged(charging, _original, widget.today),
              ),
            ),
            // The prices of plates have their own list later.
            if (_isNew || isFixed || _original.isFixed)
              AppMoneyField(
                key: _amountKey,
                label: isFixed
                    ? PaymentStrings.billAmount
                    : PaymentStrings.platePrice,
                helper: isFixed ? null : PaymentStrings.platePriceHelp,
                isRequired: isFixed,
                initialPaise: _setup.pricePaise,
                onChanged: (paise) =>
                    _change(_setup.copyWith(pricePaise: paise)),
              ),
            CycleFields(setup: _setup, today: widget.today, onChanged: _change),
            if (widget.asksCountFrom && _isNew)
              AppDateField(
                label: PaymentStrings.countFrom,
                value: _setup.countFrom,
                firstDate: widget.today.monthAfter(-12),
                lastDate: widget.today,
                onChanged: (date) => _change(_setup.copyWith(countFrom: date)),
              ),
            if (_isNew)
              PaidFields(
                vendorName: widget.vendorName,
                setup: _setup,
                today: widget.today,
                onChanged: _change,
              )
            else
              AppDropdown(
                label: PaymentStrings.timing,
                value: _setup.paysInAdvance,
                options: const [true, false],
                labelOf: (value) =>
                    PaymentStrings.timingOf(paysInAdvance: value),
                onChanged: (value) => _change(
                  _setup.copyWith(
                    paid: value ? PaidAnswer.later : PaidAnswer.after,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

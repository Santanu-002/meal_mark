import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/payment_start.dart';
import 'package:meal_mark/features/payments/presentation/widgets/cycle_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/paid_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/past_use_card.dart';

/// The page that asks how a vendor is paid.
class PaymentForm extends StatefulWidget {
  const PaymentForm({
    required this.vendorName,
    required this.setup,
    required this.today,
    required this.onSaved,
    required this.onRemoved,
    required this.meals,
    required this.rules,
    this.marks = const [],
    this.terms,
    this.removeTitle = PaymentsStrings.stopTitle,
    this.removeMessage = PaymentsStrings.stopMessage,
    this.asksCountFrom = false,
    this.others = const {},
    super.key,
  });

  final String vendorName;

  /// The answers to start with.
  final PaymentSetup setup;
  final DateTime today;
  final ValueChanged<PaymentStart> onSaved;

  /// What past meals are worked out from.
  final List<Meal> meals;
  final List<HolidayRule> rules;
  final List<MealMark> marks;

  /// Null if there is nothing to remove yet.
  final VoidCallback? onRemoved;

  final String removeTitle;
  final String removeMessage;

  /// What is being changed. For a new vendor, the form also asks what was paid
  /// before, for which there are entries later.
  final PaymentTerms? terms;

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
  late final _terms = widget.terms;
  late final _original = widget.setup;
  late PaymentSetup _setup = widget.setup;

  /// A new one makes the amount field show the amount of [_setup] again.
  var _amountKey = UniqueKey();

  bool get _isNew => _terms == null;

  PaymentStart get _start => PaymentStart(
    _setup,
    meals: widget.meals,
    rules: widget.rules,
    marks: widget.marks,
    today: widget.today,
  );

  /// Whether enough is known to work out what is left of a payment.
  bool get _hasPastUse => switch (_setup) {
    PaymentSetup(
      paid: PaidAnswer.paid,
      paidPaise: _?,
      paidOn: _?,
      :final useFrom?,
    ) =>
      useFrom.isBefore(widget.today) &&
          (!_setup.isFixed || _setup.pricePaise != null),
    _ => false,
  };

  void _change(PaymentSetup setup) => setState(() => _setup = setup);

  void _changeWithAmount(PaymentSetup setup) {
    _amountKey = UniqueKey();
    _change(setup);
  }

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_start);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isFixed = _setup.isFixed;
    final startsOn = switch (_terms) {
      final terms? => _setup.changing(terms, widget.today).startsOn,
      null => null,
    };

    return AppScaffold(
      title: widget.vendorName,
      layout: AppScaffoldLayout.scroll,
      footer: EditActions(
        onSave: _save,
        onRemove: widget.onRemoved,
        removeTitle: widget.removeTitle,
        removeMessage: widget.removeMessage,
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
                      label: PaymentsStrings.sameAs(name),
                      onPressed: () => _changeWithAmount(_setup.like(other)),
                    ),
                ],
              ),
            AppDropdown(
              label: PaymentsStrings.charging,
              value: _setup.charging,
              options: Charging.values,
              labelOf: PaymentsStrings.chargingOf,
              onChanged: (charging) => _changeWithAmount(
                _setup.charged(charging, _original, widget.today),
              ),
            ),
            // The prices of plates have their own list later.
            if (_isNew || isFixed || _original.isFixed)
              AppMoneyField(
                key: _amountKey,
                label: isFixed
                    ? PaymentsStrings.billAmount
                    : MealsStrings.platePrice,
                // Without one, plates would stay free after a fixed amount.
                isRequired: isFixed || !_isNew,
                helper: isFixed || !_isNew
                    ? null
                    : PaymentsStrings.platePriceHelp,
                initialPaise: _setup.pricePaise,
                onChanged: (paise) =>
                    _change(_setup.copyWith(pricePaise: paise)),
              ),
            CycleFields(setup: _setup, today: widget.today, onChanged: _change),
            if (!_isNew && _setup.billPlan != _original.billPlan)
              AppDropdown(
                label: PaymentsStrings.changedBills,
                value: _setup.keepsBills,
                options: const [true, false],
                labelOf: (keepsBills) =>
                    PaymentsStrings.changedBillsOf(keepsBills: keepsBills),
                onChanged: (keepsBills) =>
                    _change(_setup.copyWith(keepsBills: keepsBills)),
              ),
            if (widget.asksCountFrom && _isNew)
              AppDateField(
                label: PaymentsStrings.countFrom,
                value: _setup.countFrom,
                firstDate: widget.today.monthAfter(-12),
                lastDate: widget.today,
                onChanged: (date) => _change(_setup.copyWith(countFrom: date)),
              ),
            if (_isNew) ...[
              PaidFields(
                vendorName: widget.vendorName,
                setup: _setup,
                today: widget.today,
                onChanged: _change,
              ),
              if (_hasPastUse) PastUseCard(_start),
            ] else
              AppDropdown(
                label: PaymentsStrings.timing,
                value: _setup.paysInAdvance,
                options: const [true, false],
                labelOf: (value) =>
                    PaymentsStrings.timingOf(paysInAdvance: value),
                onChanged: (value) => _change(
                  _setup.copyWith(
                    paid: value ? PaidAnswer.later : PaidAnswer.after,
                  ),
                ),
              ),
            if (startsOn != null)
              Text(
                [
                  PaymentsStrings.appliesFrom(
                    MaterialLocalizations.of(context).formatShortDate(startsOn),
                  ),
                  if (isFixed && !_original.isFixed) PaymentsStrings.pricesEnd,
                ].join(' '),
              ),
          ],
        ),
      ),
    );
  }
}

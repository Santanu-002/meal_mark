import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_day_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';
import 'package:meal_mark/features/payments/presentation/widgets/priced_meal_dropdown.dart';

/// The page that asks what is served on each weekday from a date on.
class MenuForm extends StatefulWidget {
  const MenuForm({
    required this.change,
    required this.last,
    required this.meals,
    required this.onSaved,
    super.key,
  });

  /// The one that the page opens with counts, also once it is saved.
  final PriceChange change;

  /// The latest menu, to copy from.
  final List<VendorPrice> last;

  /// Including those that were removed, which may still have a menu.
  final List<Meal> meals;

  /// Saves the prices of each day, in place of those that are removed.
  final void Function(List<VendorPrice> prices, {List<VendorPrice> removed})
  onSaved;

  @override
  State<MenuForm> createState() => _MenuFormState();
}

class _MenuFormState extends State<MenuForm> {
  final _form = GlobalKey<FormState>();
  late final _change = widget.change;
  late final _old = _change.old;
  late var _days = _daysOf(_old);
  late DateTime? _startsOn = _old.firstOrNull?.startsOn;
  late DateTime? _endsOn = _old.firstOrNull?.endsOn;
  late String? _mealId = _old.firstOrNull?.mealId;

  static Map<int, MenuDay> _daysOf(List<VendorPrice> menu) => {
    for (var weekday = 1; weekday <= DateTime.daysPerWeek; weekday++)
      weekday: MenuDay.of(
        menu.firstOrNullWhere((price) => price.weekday == weekday),
      ),
  };

  List<VendorPrice> get _prices => [
    if (_startsOn case final startsOn?)
      for (final MapEntry(key: weekday, value: day) in _days.entries)
        if (day.pricePaise case final paise?)
          VendorPrice(
            id: const Uuid().v4(),
            vendorId: _change.terms.vendorId,
            mealId: _mealId,
            weekday: weekday,
            startsOn: startsOn,
            endsOn: _endsOn,
            pricePaise: paise,
            dish: day.dish,
          ),
  ];

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_prices, removed: _old);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isNew = _old.isEmpty;
    final startsOn = _startsOn;
    final meals = widget.meals;
    final earliest = _change.earliest;
    final isEarlier = !isNew && _old.first.startsOn.isBefore(earliest);
    final latest = _change.today
        .orLater(earliest)
        .monthAfter(PaymentSetup.maxMonths);
    final prices = _prices;

    return AppScaffold(
      title: isNew ? MenuStrings.add : MenuStrings.edit,
      layout: AppScaffoldLayout.scroll,
      footer: EditActions(
        onSave: _save,
        onRemove: isNew ? null : () => widget.onSaved(const [], removed: _old),
        removeTitle: MenuStrings.removeTitle,
        removeMessage: MenuStrings.removeMessage,
      ),
      body: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            const Text(MenuStrings.help),
            if (isNew && widget.last.isNotEmpty)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppActionChip(
                  icon: AppIcons.copy,
                  label: MenuStrings.copyLast,
                  onPressed: () => setState(() {
                    _days = _daysOf(widget.last);
                    _mealId = widget.last.first.mealId;
                  }),
                ),
              ),
            if (meals.length > 1)
              PricedMealDropdown(
                meals: meals,
                mealId: _mealId,
                onChanged: (mealId) => setState(() => _mealId = mealId),
              ),
            SideBySide(
              first: AppDateField(
                label: PaymentsStrings.startsOn,
                value: startsOn,
                isEnabled: !isEarlier,
                firstDate: earliest,
                lastDate: latest,
                validator: AppDateField.required,
                onChanged: (date) => setState(() {
                  _startsOn = date;
                  if (_endsOn?.isBefore(date) ?? false) _endsOn = null;
                }),
              ),
              second: AppDateField(
                label: MenuStrings.endsOn,
                value: _endsOn,
                firstDate: startsOn ?? earliest,
                lastDate: latest,
                isEnabled: !isEarlier,
                onChanged: (date) => setState(() => _endsOn = date),
                onCleared: () => setState(() => _endsOn = null),
              ),
            ),
            if (_endsOn != null) const Text(MenuStrings.afterEnd),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Above all days, as the form scrolls to it.
                FormField<void>(
                  validator: (_) =>
                      _days.values.every((day) => day.pricePaise == null)
                      ? MenuStrings.dayRequired
                      : null,
                  builder: (field) => switch (field.errorText) {
                    final error? when prices.isEmpty => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Text(
                        error,
                        style: TextStyle(
                          color: context.colors.errorMessage.text,
                        ),
                      ),
                    ),
                    _ => const SizedBox.shrink(),
                  },
                ),
                Column(
                  spacing: AppSpacing.md,
                  children: [
                    for (final MapEntry(key: weekday, value: day)
                        in _days.entries)
                      MenuDayFields(
                        key: ObjectKey(day),
                        label: context.localizations.weekdayName(weekday),
                        day: day,
                        onChanged: () => setState(() {}),
                      ),
                  ],
                ),
              ],
            ),
            ?PriceEffectText.of(
              prices.isEmpty ? null : _change.previewOf(prices),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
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
import 'package:meal_mark/features/payments/presentation/widgets/menu_day_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';
import 'package:meal_mark/features/payments/presentation/widgets/priced_meal_dropdown.dart';

/// Adds what is served on each weekday from a date on, or edits [menu].
class MenuSheet extends StatefulWidget {
  const MenuSheet({
    required this.vendorId,
    required this.menu,
    required this.last,
    required this.meals,
    required this.today,
    required this.earliest,
    required this.previewOf,
    required this.onSaved,
    required this.onRemoved,
    super.key,
  });

  final String vendorId;

  /// Empty for a new one.
  final List<VendorPrice> menu;

  /// The latest menu, to copy from.
  final List<VendorPrice> last;

  /// Including those that were removed, which may still have a menu.
  final List<Meal> meals;
  final DateTime today;

  /// The first date it can start. One from before it stays on its dates,
  /// because the vendor charged in another way after that.
  final DateTime earliest;

  /// What saving the prices would do.
  final PricePreview Function(List<VendorPrice> prices) previewOf;
  final ValueChanged<List<VendorPrice>> onSaved;
  final VoidCallback onRemoved;

  @override
  State<MenuSheet> createState() => _MenuSheetState();
}

class _MenuSheetState extends State<MenuSheet> {
  final _form = GlobalKey<FormState>();
  late var _days = _daysOf(widget.menu);
  late DateTime? _startsOn = widget.menu.firstOrNull?.startsOn;
  late DateTime? _endsOn = widget.menu.firstOrNull?.endsOn;
  late String? _mealId = widget.menu.firstOrNull?.mealId;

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
            vendorId: widget.vendorId,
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
    widget.onSaved(_prices);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.menu.isEmpty;
    final startsOn = _startsOn;
    final MenuSheet(:meals, :earliest) = widget;
    final isEarlier = !isNew && widget.menu.first.startsOn.isBefore(earliest);
    final latest = widget.today
        .orLater(earliest)
        .monthAfter(PaymentSetup.maxMonths);
    final prices = _prices;

    return AppSheet(
      title: isNew ? MenuStrings.add : MenuStrings.edit,
      subtitle: MenuStrings.help,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              if (isNew && widget.last.isNotEmpty)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AppActionChip(
                    icon: Icons.copy_rounded,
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
              FormField<void>(
                validator: (_) =>
                    _days.values.every((day) => day.pricePaise == null)
                    ? MenuStrings.dayRequired
                    : null,
                builder: (field) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    if (field.errorText case final error? when prices.isEmpty)
                      Text(
                        error,
                        style: TextStyle(
                          color: context.colors.errorMessage.text,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        ?PriceEffectText.of(prices.isEmpty ? null : widget.previewOf(prices)),
        EditActions(
          onSave: _save,
          onRemove: isNew ? null : widget.onRemoved,
          removeTitle: MenuStrings.removeTitle,
          removeMessage: MenuStrings.removeMessage,
        ),
      ],
    );
  }
}

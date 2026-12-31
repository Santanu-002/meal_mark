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
import 'package:meal_mark/features/payments/domain/ledger.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_day_fields.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';

/// Adds what is served on each weekday from a date on, or edits [menu].
class MenuSheet extends StatefulWidget {
  const MenuSheet({
    required this.vendorId,
    required this.menu,
    required this.last,
    required this.meals,
    required this.today,
    required this.effectOf,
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

  /// What the prices would change about the meals so far.
  final PriceEffect? Function(List<VendorPrice> prices) effectOf;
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
    final meals = [
      for (final meal in widget.meals)
        if (!meal.isArchived || meal.id == _mealId) meal,
    ];
    final earliest = widget.today.monthAfter(-12);
    final latest = widget.today.monthAfter(12);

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
                AppDropdown<Meal?>(
                  label: PaymentsStrings.pricedMeal,
                  value: meals.firstOrNullWhere((meal) => meal.id == _mealId),
                  options: [null, ...meals],
                  labelOf: (meal) => meal?.name ?? PaymentsStrings.allMeals,
                  onChanged: (meal) => setState(() => _mealId = meal?.id),
                ),
              SideBySide(
                first: AppDateField(
                  label: PaymentsStrings.startsOn,
                  value: startsOn,
                  firstDate: startsOn != null && startsOn.isBefore(earliest)
                      ? startsOn
                      : earliest,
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
                  onChanged: (date) => setState(() => _endsOn = date),
                ),
              ),
              for (final MapEntry(key: weekday, value: day) in _days.entries)
                MenuDayFields(
                  key: ObjectKey(day),
                  label: MaterialLocalizations.of(context).weekdayName(weekday),
                  day: day,
                  onChanged: () => setState(() {}),
                ),
              FormField<void>(
                validator: (_) =>
                    _days.values.every((day) => day.pricePaise == null)
                    ? MenuStrings.dayRequired
                    : null,
                builder: (field) => field.errorText == null
                    ? const SizedBox.shrink()
                    : Text(
                        field.errorText!,
                        style: TextStyle(color: context.colorScheme.error),
                      ),
              ),
            ],
          ),
        ),
        PriceEffectText(_prices.isEmpty ? null : widget.effectOf(_prices)),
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

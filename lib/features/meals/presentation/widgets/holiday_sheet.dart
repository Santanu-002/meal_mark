import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/edit_actions.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_dates_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_labels.dart';

/// Adds days off, or edits [rule].
class HolidaySheet extends StatefulWidget {
  const HolidaySheet({
    required this.meals,
    required this.vendors,
    required this.onSaved,
    required this.onRemoved,
    this.rule,
    super.key,
  });

  final HolidayRule? rule;
  final List<Meal> meals;
  final List<Vendor> vendors;
  final ValueChanged<HolidayRule> onSaved;
  final ValueChanged<HolidayRule> onRemoved;

  @override
  State<HolidaySheet> createState() => _HolidaySheetState();
}

class _HolidaySheetState extends State<HolidaySheet> {
  static const _noon = 12 * 60;

  late var _rule =
      widget.rule ??
      HolidayRule(
        id: const Uuid().v4(),
        dates: HolidayDates.range(
          from: DateTime.now().dateOnly,
          to: DateTime.now().dateOnly,
        ),
      );

  void _change(HolidayRule rule) => setState(() => _rule = rule);

  /// Everything the days off can be for, as a rule with the same dates.
  List<HolidayRule> get _targets => [
    _rule.copyWith(mealId: null, vendorId: null, minute: null),
    for (final meal in widget.meals)
      meal.id == _rule.mealId
          ? _rule
          : _rule.copyWith(mealId: meal.id, vendorId: null, minute: null),
    for (final vendor in widget.vendors)
      _rule.copyWith(mealId: null, vendorId: vendor.id, minute: null),
  ];

  @override
  Widget build(BuildContext context) {
    final rule = widget.rule;
    final meal = widget.meals.firstOrNullWhere(
      (meal) => meal.id == _rule.mealId,
    );

    return AppSheet(
      title: rule == null ? DaysOffStrings.add : DaysOffStrings.edit,
      hasSidePadding: false,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            HolidayDatesField(
              dates: _rule.dates,
              onChanged: (dates) => _change(_rule.copyWith(dates: dates)),
            ),
            SidePadding(
              child: AppDropdown(
                label: DaysOffStrings.whichMeals,
                value: _rule,
                options: _targets,
                labelOf: (rule) =>
                    rule.targetLabel(widget.meals, widget.vendors),
                onChanged: _change,
              ),
            ),
            if (meal != null)
              AppSwitchField(
                label: DaysOffStrings.otherTime,
                value: _rule.minute != null,
                onChanged: (hasTime) => _change(
                  _rule.copyWith(
                    minute: hasTime ? meal.icon.usualMinute ?? _noon : null,
                  ),
                ),
              ),
            if (_rule.minute case final minute?)
              SidePadding(
                child: AppTimeField(
                  label: DaysOffStrings.time,
                  value: minute.asTime,
                  onChanged: (time) =>
                      _change(_rule.copyWith(minute: time.minuteOfDay)),
                ),
              ),
          ],
        ),
        SidePadding(
          child: EditActions(
            onSave: () {
              widget.onSaved(_rule);
              return true;
            },
            onRemove: rule == null ? null : () => widget.onRemoved(rule),
            removeTitle: DaysOffStrings.removeTitle,
            removeMessage: DaysOffStrings.removeMessage,
          ),
        ),
      ],
    );
  }
}

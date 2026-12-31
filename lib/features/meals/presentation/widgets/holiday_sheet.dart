import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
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

  final _form = GlobalKey<FormState>();
  late HolidayDates? _dates = widget.rule?.dates;
  late HolidayTarget _target =
      widget.rule?.target ?? (mealId: null, vendorId: null);
  late int? _minute = widget.rule?.minute;

  /// Everything the days off can be for.
  List<HolidayTarget> get _targets => [
    (mealId: null, vendorId: null),
    for (final meal in widget.meals) (mealId: meal.id, vendorId: null),
    for (final vendor in widget.vendors) (mealId: null, vendorId: vendor.id),
  ];

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(
      HolidayRule(
        id: widget.rule?.id ?? const Uuid().v4(),
        dates: _dates!,
        mealId: _target.mealId,
        vendorId: _target.vendorId,
        minute: _minute,
      ),
    );
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final rule = widget.rule;
    final meal = widget.meals.firstOrNullWhere(
      (meal) => meal.id == _target.mealId,
    );

    return AppSheet(
      title: rule == null ? DaysOffStrings.add : DaysOffStrings.edit,
      hasSidePadding: false,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              HolidayDatesField(
                dates: _dates,
                onChanged: (dates) => setState(() => _dates = dates),
              ),
              SidePadding(
                child: AppDropdown(
                  label: DaysOffStrings.whichMeals,
                  value: _target,
                  options: _targets,
                  labelOf: (target) =>
                      target.label(widget.meals, widget.vendors),
                  onChanged: (target) => setState(() {
                    // The time was for the meal before.
                    if (target != _target) _minute = null;
                    _target = target;
                  }),
                ),
              ),
              if (meal != null)
                AppSwitchField(
                  label: DaysOffStrings.otherTime,
                  value: _minute != null,
                  onChanged: (hasTime) => setState(
                    () => _minute = hasTime
                        ? meal.icon.usualMinute ?? _noon
                        : null,
                  ),
                ),
              if (_minute case final minute?)
                SidePadding(
                  child: AppTimeField(
                    label: DaysOffStrings.time,
                    value: minute.asTime,
                    onChanged: (time) =>
                        setState(() => _minute = time.minuteOfDay),
                  ),
                ),
            ],
          ),
        ),
        SidePadding(
          child: EditActions(
            onSave: _save,
            onRemove: rule == null ? null : () => widget.onRemoved(rule),
            removeTitle: DaysOffStrings.removeTitle,
            removeMessage: DaysOffStrings.removeMessage,
          ),
        ),
      ],
    );
  }
}

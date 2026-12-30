import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

/// Chooses who a meal comes from, on every day or weekday by weekday.
///
/// It reaches the edges, so it needs a page without side padding.
class MealDaysField extends StatefulWidget {
  const MealDaysField({
    required this.days,
    required this.vendors,
    required this.onChanged,
    this.label = MealsStrings.usuallyFrom,
    super.key,
  });

  final String label;
  final List<MealDay> days;
  final List<Vendor> vendors;
  final ValueChanged<List<MealDay>> onChanged;

  @override
  State<MealDaysField> createState() => _MealDaysFieldState();
}

class _MealDaysFieldState extends State<MealDaysField> {
  late var _isExpanded = !widget.days.isSameEveryDay;

  List<MealDay> get _choices => [
    const MealDay(),
    for (final vendor in widget.vendors) MealDay(vendorId: vendor.id),
  ];

  String _labelOf(MealDay day) {
    if (day.isOff) return MealsStrings.dayOff;
    if (widget.vendors.isEmpty) return MealsStrings.asUsual;
    return widget.vendors
            .firstOrNullWhere((vendor) => vendor.id == day.vendorId)
            ?.name ??
        MealsStrings.noProvider;
  }

  void _setExpanded(bool isExpanded) {
    setState(() => _isExpanded = isExpanded);
    if (!isExpanded) widget.onChanged(List.filled(7, widget.days.usual));
  }

  @override
  Widget build(BuildContext context) {
    final weekdays = _weekdayNames(context);

    return Column(
      spacing: AppSpacing.md,
      children: [
        if (widget.vendors.isNotEmpty && !widget.days.every((day) => day.isOff))
          SidePadding(
            child: AppDropdown(
              label: widget.label,
              value: widget.days.usual,
              options: _choices,
              labelOf: _labelOf,
              onChanged: (day) =>
                  widget.onChanged(widget.days.replaceUsual(day)),
            ),
          ),
        AppSwitchField(
          label: MealsStrings.differentDays,
          value: _isExpanded,
          onChanged: _setExpanded,
        ),
        if (_isExpanded)
          for (final (index, day) in widget.days.indexed)
            SidePadding(
              child: AppDropdown(
                label: weekdays[index],
                value: day,
                options: [..._choices, const MealDay(isOff: true)],
                labelOf: _labelOf,
                onChanged: (day) =>
                    widget.onChanged([...widget.days]..[index] = day),
              ),
            ),
      ],
    );
  }

  /// From Monday. The full date starts with the weekday's name.
  static List<String> _weekdayNames(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    return [
      // 1 January 2024 was a Monday.
      for (var day = 1; day <= 7; day++)
        localizations.formatFullDate(DateTime(2024, 1, day)).split(',').first,
    ];
  }
}

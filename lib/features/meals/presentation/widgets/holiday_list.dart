import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_labels.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_sheet.dart';

/// The user's days off, with a button to add some.
class HolidayList extends StatelessWidget {
  const HolidayList({
    required this.rules,
    required this.meals,
    required this.vendors,
    required this.onSaved,
    required this.onRemoved,
    super.key,
  });

  final List<HolidayRule> rules;
  final List<Meal> meals;
  final List<Vendor> vendors;
  final ValueChanged<HolidayRule> onSaved;
  final ValueChanged<HolidayRule> onRemoved;

  @override
  Widget build(BuildContext context) {
    void open([HolidayRule? rule]) => showAppSheet(
      context,
      HolidaySheet(
        rule: rule,
        meals: meals,
        vendors: vendors,
        onSaved: onSaved,
        onRemoved: onRemoved,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        for (final rule in rules)
          AppCardTile(
            key: ValueKey(rule.id),
            title: rule.target.label(meals, vendors),
            subtitle: Text(rule.datesLabel(context)),
            onTap: () => open(rule),
          ),
        AppButton(
          label: DaysOffStrings.add,
          variant: AppButtonVariant.tonal,
          icon: const Icon(AppIcons.add),
          onPressed: open,
        ),
      ],
    );
  }
}

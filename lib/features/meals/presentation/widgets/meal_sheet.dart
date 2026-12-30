import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/edit_actions.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_schedule_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/name_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';

/// Adds a meal, or edits [meal].
class MealSheet extends StatefulWidget {
  const MealSheet({
    required this.others,
    required this.onSaved,
    this.meal,
    this.vendors,
    this.onRemoved,
    super.key,
  });

  final Meal? meal;

  /// The user's other meals.
  final Iterable<Meal> others;

  /// Null hides who the meal comes from, which the survey asks later.
  final List<Vendor>? vendors;
  final ValueChanged<Meal> onSaved;
  final ValueChanged<Meal>? onRemoved;

  @override
  State<MealSheet> createState() => _MealSheetState();
}

class _MealSheetState extends State<MealSheet> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.meal?.name);
  late var _meal =
      widget.meal ??
      Meal(
        id: const Uuid().v4(),
        name: '',
        icon: MealIcon.lunch,
        startsOn: DateTime.now().dateOnly,
      );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _change(Meal meal) => setState(() => _meal = meal);

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_meal.copyWith(name: _name.text.trim()));
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final meal = widget.meal;
    final vendors = widget.vendors;
    final onRemoved = widget.onRemoved;

    return AppSheet(
      title: meal == null ? MealsStrings.addMeal : MealsStrings.editMeal,
      hasSidePadding: false,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              SidePadding(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.md,
                  children: [
                    NameField(
                      controller: _name,
                      label: MealsStrings.mealName,
                      hint: MealsStrings.mealNameHint,
                      maxLength: Meal.maxNameLength,
                      takenNames: widget.others.map((meal) => meal.name),
                    ),
                    OptionPicker(
                      label: MealsStrings.icon,
                      selected: _meal.icon,
                      options: MealIcon.values,
                      labelOf: MealsStrings.mealIconOf,
                      builder: (icon) => RoundIcon(icon.data),
                      onSelected: (icon) => _change(_meal.copyWith(icon: icon)),
                    ),
                    PlatesDropdown(
                      label: MealsStrings.usualPlates,
                      halfPlates: _meal.halfPlates,
                      onChanged: (halfPlates) =>
                          _change(_meal.copyWith(halfPlates: halfPlates)),
                    ),
                    if (vendors != null && vendors.isNotEmpty)
                      AppDropdown(
                        label: MealsStrings.usuallyFrom,
                        value: vendors.firstOrNullWhere(
                          (vendor) => vendor.id == _meal.usualVendorId,
                        ),
                        options: [null, ...vendors],
                        labelOf: (vendor) =>
                            vendor?.name ?? MealsStrings.noProvider,
                        onChanged: (vendor) =>
                            _change(_meal.withVendor(vendor?.id)),
                      ),
                    MealScheduleField(
                      label: MealsStrings.daysAndTime,
                      times: _meal.times,
                      onChanged: (times) => _change(_meal.withTimes(times)),
                    ),
                  ],
                ),
              ),
              AppSwitchField(
                label: MealsStrings.blankNotTaken,
                help: MealsStrings.blankNotTakenHelp,
                value: _meal.isBlankNotTaken,
                onChanged: (isBlankNotTaken) =>
                    _change(_meal.copyWith(isBlankNotTaken: isBlankNotTaken)),
              ),
            ],
          ),
        ),
        SidePadding(
          child: EditActions(
            onSave: _save,
            onRemove: meal == null || onRemoved == null
                ? null
                : () => onRemoved(meal),
            removeTitle: MealsStrings.removeMeal,
            removeMessage: MealsStrings.removeMealMessage,
          ),
        ),
      ],
    );
  }
}

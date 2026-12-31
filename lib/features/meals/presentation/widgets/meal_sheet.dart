import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_schedule_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/name_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';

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

  /// Null in the survey, which asks separately who meals come from and how
  /// they are marked.
  final List<Vendor>? vendors;
  final ValueChanged<Meal> onSaved;
  final ValueChanged<Meal>? onRemoved;

  @override
  State<MealSheet> createState() => _MealSheetState();
}

class _MealSheetState extends State<MealSheet> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.meal?.name);
  late var _meal = widget.meal ?? _newMeal();

  /// Marked like most of the others.
  Meal _newMeal() => Marking.usualOf(widget.others).applyTo(
    Meal(
      id: const Uuid().v4(),
      name: '',
      icon: MealIcon.lunch,
      startsOn: DateTime.now().dateOnly,
    ),
    DateTime.now(),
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
                      onSelected: (icon) => _change(
                        // The times of a saved meal are what the user chose.
                        meal == null
                            ? _meal.withIcon(icon)
                            : _meal.copyWith(icon: icon),
                      ),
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
                    PlatesDropdown(
                      label: MealsStrings.usualPlates,
                      halfPlates: _meal.halfPlates,
                      onChanged: (halfPlates) =>
                          _change(_meal.copyWith(halfPlates: halfPlates)),
                    ),
                    MealScheduleField(
                      // Starts again when times are suggested.
                      key: ValueKey((_meal.icon, _meal.isAutomatic)),
                      label: MealsStrings.daysAndTime,
                      times: _meal.times,
                      onChanged: (times) => _change(_meal.withTimes(times)),
                    ),
                  ],
                ),
              ),
              // The survey asks how all meals are marked.
              if (vendors != null)
                MarkingFields(meal: _meal, onChanged: _change),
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

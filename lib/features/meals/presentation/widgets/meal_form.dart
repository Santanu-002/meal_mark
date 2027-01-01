import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/look_button.dart';
import 'package:meal_mark/features/meals/presentation/widgets/look_sheet.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_schedule_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/name_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/plates_dropdown.dart';

/// The page that adds a meal, or edits [meal].
class MealForm extends StatefulWidget {
  const MealForm({
    required this.others,
    required this.onSaved,
    required this.onRemoved,
    this.meal,
    this.vendors,
    super.key,
  });

  final Meal? meal;

  /// The user's other meals.
  final Iterable<Meal> others;

  /// Null in the survey, which asks separately who meals come from and how
  /// they are marked.
  final List<Vendor>? vendors;
  final ValueChanged<Meal> onSaved;
  final ValueChanged<Meal> onRemoved;

  @override
  State<MealForm> createState() => _MealFormState();
}

class _MealFormState extends State<MealForm> {
  final _form = GlobalKey<FormState>();

  /// Stays the same while the page closes after a change.
  late final _original = widget.meal;
  late final _name = TextEditingController(text: _original?.name);
  late var _meal = _original ?? _newMeal();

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

  Future<void> _chooseLook() async {
    final look = await showAppSheet<Look<MealIcon>>(
      context,
      LookSheet(
        look: (icon: _meal.icon, color: _meal.color),
        icons: MealIcon.values,
        dataOf: (icon) => icon.data,
        labelOf: MealsStrings.mealIconOf,
        colors: const [null, ...LabelColor.values],
      ),
    );
    if (look == null || !mounted) return;
    final (:icon, :color) = look;
    // The times of a saved meal are what the user chose.
    final meal = _original == null
        ? _meal.withIcon(icon)
        : _meal.copyWith(icon: icon);
    _change(meal.copyWith(color: color));
  }

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_meal.copyWith(name: _name.text.trim()));
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final meal = _original;
    final vendors = widget.vendors;

    return AppScaffold(
      title: meal == null ? MealsStrings.addMeal : MealsStrings.editMeal,
      layout: AppScaffoldLayout.scroll,
      hasSidePadding: false,
      footer: EditActions(
        onSave: _save,
        onRemove: meal == null ? null : () => widget.onRemoved(meal),
        removeTitle: MealsStrings.removeMeal,
        removeMessage: MealsStrings.removeMealMessage,
      ),
      body: Form(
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
                    prefix: LookButton(
                      icon: _meal.icon.data,
                      color: _meal.color?.of(context),
                      onPressed: _chooseLook,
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
            if (vendors != null) MarkingFields(meal: _meal, onChanged: _change),
          ],
        ),
      ),
    );
  }
}

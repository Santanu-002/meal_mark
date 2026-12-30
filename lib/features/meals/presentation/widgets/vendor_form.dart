import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';
import 'package:meal_mark/features/meals/presentation/widgets/edit_actions.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/name_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_meals_field.dart';

/// The page that adds a vendor, or edits [vendor]: how they look, and which
/// meals they provide when.
class VendorForm extends StatefulWidget {
  const VendorForm({
    required this.meals,
    required this.others,
    required this.onSaved,
    required this.onRemoved,
    this.vendor,
    super.key,
  });

  final Vendor? vendor;
  final List<Meal> meals;

  /// The user's other vendors.
  final Iterable<Vendor> others;

  /// Gets the meals that changed too.
  final void Function(Vendor vendor, List<Meal> meals) onSaved;
  final ValueChanged<Vendor> onRemoved;

  @override
  State<VendorForm> createState() => _VendorFormState();
}

class _VendorFormState extends State<VendorForm> {
  final _form = GlobalKey<FormState>();

  /// Stays the same while the page closes after a change.
  late final _original = widget.vendor;
  late final _name = TextEditingController(text: _original?.name);
  late var _vendor =
      _original ?? Vendor(id: const Uuid().v4(), name: '', color: _unusedColor);
  late var _times = _currentTimes;

  /// A new vendor provides the user's only meal, if there is just one.
  Map<String, WeekTimes> get _currentTimes => switch (widget.meals) {
    [final meal] when _original == null => {meal.id: meal.openTimes},
    final meals => {
      for (final meal in meals)
        if (meal.timesFrom(_vendor.id) case final times when times.isNotEmpty)
          meal.id: times,
    },
  };

  VendorColor get _unusedColor =>
      VendorColor.values.firstOrNullWhere(
        (color) => widget.others.none((vendor) => vendor.color == color),
      ) ??
      VendorColor.values.first;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  bool _save() {
    if (!_form.validate()) return false;
    widget.onSaved(_vendor.copyWith(name: _name.text.trim()), [
      for (final meal in widget.meals)
        if (meal.withTimesFrom(_vendor.id, _times[meal.id] ?? const {})
            case final changed when changed != meal)
          changed,
    ]);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final vendor = _original;

    return AppScaffold(
      title: vendor == null
          ? MealsStrings.addProvider
          : MealsStrings.editProvider,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.md,
                  children: [
                    NameField(
                      controller: _name,
                      label: MealsStrings.providerName,
                      hint: MealsStrings.providerNameHint,
                      maxLength: Vendor.maxNameLength,
                      takenNames: widget.others.map((vendor) => vendor.name),
                    ),
                    OptionPicker(
                      label: MealsStrings.color,
                      selected: _vendor.color,
                      options: VendorColor.values,
                      labelOf: MealsStrings.colorOf,
                      builder: (color) => RoundIcon(null, color: color),
                      onSelected: (color) => setState(
                        () => _vendor = _vendor.copyWith(color: color),
                      ),
                    ),
                    OptionPicker(
                      label: MealsStrings.icon,
                      selected: _vendor.icon,
                      options: VendorIcon.values,
                      labelOf: MealsStrings.vendorIconOf,
                      builder: (icon) =>
                          RoundIcon(icon.data, color: _vendor.color),
                      onSelected: (icon) => setState(
                        () => _vendor = _vendor.copyWith(icon: icon),
                      ),
                    ),
                    if (widget.meals.isNotEmpty)
                      VendorMealsField(
                        meals: widget.meals,
                        others: widget.others,
                        times: _times,
                        onChanged: (times) => setState(() => _times = times),
                      ),
                  ],
                ),
              ),
            ),
          ),
          EditActions(
            onSave: _save,
            onRemove: vendor == null ? null : () => widget.onRemoved(vendor),
            removeTitle: MealsStrings.removeProvider,
            removeMessage: MealsStrings.removeProviderMessage,
          ),
        ],
      ),
    );
  }
}

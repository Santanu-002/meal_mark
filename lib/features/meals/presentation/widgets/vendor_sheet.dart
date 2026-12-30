import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/edit_sheet_actions.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/name_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';

/// Adds a vendor, or edits [vendor].
class VendorSheet extends StatefulWidget {
  const VendorSheet({
    required this.others,
    required this.onSaved,
    required this.onRemoved,
    this.vendor,
    super.key,
  });

  final Vendor? vendor;

  /// The user's other vendors.
  final Iterable<Vendor> others;
  final ValueChanged<Vendor> onSaved;
  final ValueChanged<Vendor> onRemoved;

  @override
  State<VendorSheet> createState() => _VendorSheetState();
}

class _VendorSheetState extends State<VendorSheet> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.vendor?.name);
  late var _vendor =
      widget.vendor ??
      Vendor(id: const Uuid().v4(), name: '', color: _unusedColor);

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
    widget.onSaved(_vendor.copyWith(name: _name.text.trim()));
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final vendor = widget.vendor;

    return AppSheet(
      title: vendor == null
          ? MealsStrings.addProvider
          : MealsStrings.editProvider,
      children: [
        Form(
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
                onSelected: (color) =>
                    setState(() => _vendor = _vendor.copyWith(color: color)),
              ),
              OptionPicker(
                label: MealsStrings.icon,
                selected: _vendor.icon,
                options: VendorIcon.values,
                labelOf: MealsStrings.vendorIconOf,
                builder: (icon) => RoundIcon(icon.data, color: _vendor.color),
                onSelected: (icon) =>
                    setState(() => _vendor = _vendor.copyWith(icon: icon)),
              ),
            ],
          ),
        ),
        EditSheetActions(
          onSave: _save,
          onRemove: vendor == null ? null : () => widget.onRemoved(vendor),
          removeTitle: MealsStrings.removeProvider,
          removeMessage: MealsStrings.removeProviderMessage,
        ),
      ],
    );
  }
}

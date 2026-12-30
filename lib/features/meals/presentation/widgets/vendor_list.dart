import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_sheet.dart';

/// The user's vendors, with a button to add one. Tapping one edits it.
class VendorList extends StatelessWidget {
  const VendorList({
    required this.vendors,
    required this.onSaved,
    required this.onRemoved,
    super.key,
  });

  final List<Vendor> vendors;
  final ValueChanged<Vendor> onSaved;
  final ValueChanged<Vendor> onRemoved;

  void _open(BuildContext context, [Vendor? vendor]) => showAppSheet(
    context,
    VendorSheet(
      vendor: vendor,
      others: vendors.where((other) => other != vendor),
      onSaved: onSaved,
      onRemoved: onRemoved,
    ),
  );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.sm,
    children: [
      for (final vendor in vendors)
        Card(
          key: ValueKey(vendor.id),
          child: ListTile(
            leading: RoundIcon(vendor.icon.data, color: vendor.color),
            title: Text(vendor.name),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => _open(context, vendor),
          ),
        ),
      AppButton(
        label: MealsStrings.addProvider,
        variant: AppButtonVariant.tonal,
        icon: const Icon(Icons.add_rounded),
        onPressed: () => _open(context),
      ),
    ],
  );
}

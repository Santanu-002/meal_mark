import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_tile.dart';

/// The user's vendors, with a button to add one.
class VendorList extends StatelessWidget {
  const VendorList({
    required this.meals,
    required this.vendors,
    required this.onOpen,
    super.key,
  });

  final List<Meal> meals;
  final List<Vendor> vendors;

  /// Null adds one.
  final ValueChanged<Vendor?> onOpen;

  String _mealsOf(Vendor vendor) {
    final names = [
      for (final meal in meals)
        if (meal.timesFrom(vendor.id).isNotEmpty) meal.name,
    ];
    return names.isEmpty ? MealsStrings.noProvidedMeals : names.join(', ');
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.sm,
    children: [
      for (final vendor in vendors)
        VendorTile(
          vendor,
          key: ValueKey(vendor.id),
          subtitle: Text(_mealsOf(vendor)),
          onTap: () => onOpen(vendor),
        ),
      AppButton(
        label: MealsStrings.addProvider,
        variant: AppButtonVariant.tonal,
        icon: const Icon(AppIcons.add),
        onPressed: () => onOpen(null),
      ),
    ],
  );
}

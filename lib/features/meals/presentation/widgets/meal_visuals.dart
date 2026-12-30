import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

extension MealIconVisual on MealIcon {
  IconData get data => switch (this) {
    MealIcon.breakfast => Icons.egg_alt_rounded,
    MealIcon.lunch => Icons.lunch_dining_rounded,
    MealIcon.snacks => Icons.cookie_rounded,
    MealIcon.dinner => Icons.dinner_dining_rounded,
    MealIcon.drink => Icons.local_cafe_rounded,
    MealIcon.fruit => Icons.eco_rounded,
  };
}

extension VendorIconVisual on VendorIcon {
  IconData get data => switch (this) {
    VendorIcon.tiffin => Icons.takeout_dining_rounded,
    VendorIcon.restaurant => Icons.restaurant_rounded,
    VendorIcon.home => Icons.home_rounded,
    VendorIcon.canteen => Icons.storefront_rounded,
    VendorIcon.cafe => Icons.coffee_rounded,
    VendorIcon.delivery => Icons.delivery_dining_rounded,
  };
}

extension VendorColorVisual on VendorColor {
  Color of(BuildContext context) => context.colors.vendors[index];
}

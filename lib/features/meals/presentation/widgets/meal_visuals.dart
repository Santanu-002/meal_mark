import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

extension MealIconVisual on MealIcon {
  IconData get data => switch (this) {
    MealIcon.breakfast => AppIcons.breakfast,
    MealIcon.lunch => AppIcons.lunch,
    MealIcon.snacks => AppIcons.snacks,
    MealIcon.dinner => AppIcons.dinner,
    MealIcon.drink => AppIcons.drink,
    MealIcon.fruit => AppIcons.fruit,
  };
}

extension VendorIconVisual on VendorIcon {
  IconData get data => switch (this) {
    VendorIcon.tiffin => AppIcons.tiffin,
    VendorIcon.restaurant => AppIcons.restaurant,
    VendorIcon.home => AppIcons.home,
    VendorIcon.canteen => AppIcons.canteen,
    VendorIcon.cafe => AppIcons.cafe,
    VendorIcon.delivery => AppIcons.delivery,
  };
}

extension LabelColorVisual on LabelColor {
  Color of(BuildContext context) => context.colors.vendors[index];
}

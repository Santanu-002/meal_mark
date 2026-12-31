import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';

/// Warns that meals do not count, because their price is not known.
class UnpricedText extends StatelessWidget {
  const UnpricedText(this.meals, {super.key});

  final int meals;

  @override
  Widget build(BuildContext context) => Text(
    PaymentsStrings.unpriced(meals),
    style: TextStyle(color: context.colors.errorMessage.text),
  );
}

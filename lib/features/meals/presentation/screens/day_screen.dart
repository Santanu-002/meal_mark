import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_meals.dart';

/// Any date's meals, to look back or correct.
class DayScreen extends StatelessWidget {
  const DayScreen({required this.date, super.key});

  final DateTime date;

  @override
  Widget build(BuildContext context) => AppScaffold(
    title: context.localizations.formatMediumDate(date),
    layout: AppScaffoldLayout.scroll,
    body: DayMeals(date: date),
  );
}

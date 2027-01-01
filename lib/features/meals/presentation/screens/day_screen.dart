import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_buttons.dart';
import 'package:meal_mark/features/meals/presentation/widgets/day_meals.dart';

/// Any date's meals, to look back or correct. Starts on [date], and goes to
/// others from there.
class DayScreen extends ConsumerStatefulWidget {
  const DayScreen({required this.date, super.key});

  final DateTime date;

  @override
  ConsumerState<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends ConsumerState<DayScreen>
    with SingleTickerProviderStateMixin {
  static const _yearsToPick = 5;

  /// The one that shows, or is sliding into view.
  late var _date = widget.date;

  /// How many days the page still is from [_date].
  late final _position = AnimationController.unbounded(vsync: this);

  @override
  void didUpdateWidget(DayScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.date != oldWidget.date) _show(widget.date);
  }

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  void _show(DateTime date) {
    setState(() => _date = date);
    _position.value = 0;
  }

  void _move(int count) {
    setState(() => _date = _date.plusDays(count));
    _position
      ..value -= count
      ..slideTo(0, context);
  }

  Future<void> _pick() async {
    final today = ref.read(todayProvider);
    const months = _yearsToPick * DateTime.monthsPerYear;
    final date = await pickDate(
      context,
      value: _date,
      firstDate: today.monthAfter(-months),
      lastDate: today.monthAfter(months),
    );
    if (date != null && mounted) _show(date);
  }

  @override
  Widget build(BuildContext context) {
    // Loads the months next to it too, before the user gets there.
    ref.listen(marksAroundProvider(_date.monthAfter(0)), (_, _) {});
    final names = context.localizations;
    final isThisYear = _date.year == ref.watch(todayProvider).year;

    return AppScaffold(
      title: [
        names.formatMediumDate(_date),
        if (!isThisYear) names.formatYear(_date),
      ].join(', '),
      // So that it can be swiped below the meals too.
      layout: AppScaffoldLayout.fill,
      hasPadding: false,
      actions: [
        AppIconButton(
          label: MealsStrings.chooseDate,
          icon: AppIcons.calendar,
          onPressed: _pick,
        ),
      ],
      footer: DayButtons(date: _date, onMoved: _move),
      body: SwipePages(
        position: _position,
        onSwiped: _move,
        builder: (count) {
          final date = _date.plusDays(count);
          return Padding(
            key: ValueKey(date),
            padding: AppScaffold.padding,
            child: DayMeals(date: date),
          );
        },
      ),
    );
  }
}

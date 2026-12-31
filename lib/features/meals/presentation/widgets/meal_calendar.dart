import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_grid.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_header.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_plan_view.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_letters.dart';

/// A month or a week of marks. It opens on the current one.
class MealCalendar extends ConsumerStatefulWidget {
  const MealCalendar({required this.onDayTap, this.vendorId, super.key});

  final ValueChanged<DateTime> onDayTap;

  /// Only meals from this vendor, unless null.
  final String? vendorId;

  @override
  ConsumerState<MealCalendar> createState() => _MealCalendarState();
}

class _MealCalendarState extends ConsumerState<MealCalendar> {
  /// Any date of the month or week that shows.
  late var _date = ref.read(todayProvider);

  CalendarView get _view => ref.read(mealSettingsProvider).view;

  DateRange _rangeOf(DateTime date) => switch (_view) {
    CalendarView.month => date.wholeMonth,
    CalendarView.week => date.wholeWeek(
      context.localizations.firstDayOfWeekIndex,
    ),
  };

  void _show(DateTime date) => setState(() => _date = date);

  void _move(int count) => _show(switch (_view) {
    CalendarView.month => _date.monthAfter(count),
    CalendarView.week => _date.plusDays(DateTime.daysPerWeek * count),
  });

  void _changeView(CalendarView view) {
    final settings = ref.read(mealSettingsProvider);
    ref
        .read(mealSettingsProvider.notifier)
        .save(settings.copyWith(view: view))
        .ignore();
  }

  /// Follows today into a new month or week, unless another one shows.
  void _followToday(DateTime? previous, DateTime today) {
    if (previous != null && _rangeOf(previous) == _rangeOf(_date)) _show(today);
  }

  @override
  Widget build(BuildContext context) {
    ref
      ..listen(todayProvider, _followToday)
      ..listen(marksAroundProvider(_date.monthAfter(0)), (_, _) {});
    final today = ref.watch(todayProvider);
    final view = ref.watch(
      mealSettingsProvider.select((settings) => settings.view),
    );
    final range = _rangeOf(_date);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        CalendarHeader(
          range: range,
          view: view,
          onViewChanged: _changeView,
          onMoved: _move,
          onBackToToday: range == _rangeOf(today) ? null : () => _show(today),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.xs,
          children: [
            const WeekdayLetters(),
            // Some months have more weeks, and some weeks have no meals yet.
            KeepHeight(
              layout: view,
              child: MealPlanView(
                range: range,
                hidesOnlyMarks: true,
                builder: (plan) => CalendarGrid(
                  range: range,
                  plan: plan,
                  view: view,
                  vendorId: widget.vendorId,
                  onDayTap: widget.onDayTap,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

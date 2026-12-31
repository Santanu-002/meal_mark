import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Says that every meal is off today, and ends it.
class CurrentHolidayCard extends ConsumerWidget {
  const CurrentHolidayCard(this.rule, {required this.onClose, super.key});

  final HolidayRule rule;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(holidayProvider);

    return AppMessageCard(
      title: DaysOffStrings.currentTitle,
      message: switch (rule.dates) {
        HolidayRange(:final to?) => DaysOffStrings.until(
          context.localizations.formatMediumDate(to),
        ),
        _ => DaysOffStrings.currentOpen,
      },
      onClose: onClose,
      actions: [
        AppButton(
          label: DaysOffStrings.back,
          isLoading: ref.watch(holidayProvider).isLoading,
          onPressed: () => ref.read(holidayProvider.notifier).end(rule),
        ),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// One change to a mark: what it was, when, and why.
class MarkHistoryItem extends ConsumerWidget {
  const MarkHistoryItem(this.change, {required this.previous, super.key});

  final MarkChange change;
  final MarkChange? previous;

  String get _title => switch ((previous?.mark.status, change.mark.status)) {
    _ when change.mark.isAutomatic => MarkingStrings.markedAutomatically,
    (MarkStatus.planned, MarkStatus.cleared) => MealsStrings.backToUsual,
    (final before, final after) when before == after =>
      MealsStrings.changedByYou,
    (_, final after) => MealsStrings.changeOf(after),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MarkChange(:mark, :reason, :note) = change;
    final vendor = ref.watch(vendorsByIdProvider)[mark.vendorId];
    final localizations = context.localizations;
    final time = TimeOfDay.fromDateTime(change.changedAt);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Text(_title, style: context.textTheme.titleMedium),
        Text(
          [
            localizations.formatShortMonthDay(change.changedAt),
            localizations.formatTimeOfDay(time),
            if (mark.status == MarkStatus.planned)
              ?mark.minute?.asTime.format(context),
            if (mark.status == MarkStatus.eaten ||
                mark.status == MarkStatus.planned) ...[
              MealsStrings.platesOf(mark.halfPlates),
              ?vendor?.name,
              if (mark.pricePaise case final paise?)
                MealsStrings.perPlate(paise),
            ],
            if (mark.isCharged) MealsStrings.stillCharged,
            if (reason != null) note ?? MealsStrings.reasonOf(reason),
          ].join(' · '),
          style: TextStyle(color: context.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

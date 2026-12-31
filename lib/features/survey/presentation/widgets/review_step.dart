import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_delay_dropdown.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_meal_sheet.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Shows the plan before automatic marking starts.
class ReviewStep extends ConsumerWidget {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final next = MealPlan(
      meals: draft.meals,
      marks: const [],
      rules: draft.rules,
      today: ref.watch(todayProvider),
    ).nextAfter(DateTime.now());

    return ListView(
      children: [
        const SurveyQuestion(
          title: SurveyStrings.reviewTitle,
          message: SurveyStrings.reviewMessage,
        ),
        for (final meal in draft.meals)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: AppCardTile(
              leading: RoundIcon(meal.icon.data),
              title: meal.name,
              subtitle: Text(
                [
                  meal.times.usualMinute?.asTime.format(context) ??
                      MealsStrings.setTime,
                  ?draft.vendors
                      .firstOrNullWhere(
                        (vendor) => vendor.id == meal.usualVendorId,
                      )
                      ?.name,
                ].join(' · '),
              ),
              onTap: () => openSurveyMeal(context, ref, meal),
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        AutoDelayDropdown(
          minutes: draft.autoDelay,
          onChanged: ref.read(surveyProvider.notifier).setAutoDelay,
        ),
        if (next != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            SurveyStrings.firstMark(
              next.meal.name,
              MaterialLocalizations.of(context).formatMediumDate(next.date),
            ),
          ),
        ],
      ],
    );
  }
}

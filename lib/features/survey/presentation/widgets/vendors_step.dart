import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_days_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_list.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks who the meals come from, then which meal is from whom.
class VendorsStep extends ConsumerWidget {
  const VendorsStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return ListView(
      children: [
        const SidePadding(
          child: SurveyQuestion(
            title: SurveyStrings.vendorsTitle,
            message: SurveyStrings.vendorsMessage,
          ),
        ),
        SidePadding(
          child: VendorList(
            vendors: draft.vendors,
            onSaved: survey.saveVendor,
            onRemoved: (vendor) => survey.removeVendor(vendor.id),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (draft.vendors.isNotEmpty)
          for (final meal in draft.meals)
            MealDaysField(
              key: ValueKey(meal.id),
              label: meal.name,
              days: meal.days,
              vendors: draft.vendors,
              onChanged: (days) => survey.saveMeal(meal.copyWith(days: days)),
            ),
      ],
    );
  }
}

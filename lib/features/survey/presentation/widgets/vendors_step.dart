import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_list.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks who the meals come from, and which meals they provide.
class VendorsStep extends ConsumerWidget {
  const VendorsStep({required this.onOpenVendor, super.key});

  /// Null adds one.
  final ValueChanged<Vendor?> onOpenVendor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);

    return ListView(
      children: [
        const SurveyQuestion(
          title: SurveyStrings.vendorsTitle,
          message: SurveyStrings.vendorsMessage,
        ),
        VendorList(
          meals: draft.meals,
          vendors: draft.vendors,
          onOpen: onOpenVendor,
        ),
      ],
    );
  }
}

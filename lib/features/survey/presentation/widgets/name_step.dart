import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_form.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks for the user's name. Submit [formKey] to save it and move on.
class NameStep extends ConsumerWidget {
  const NameStep({required this.formKey, super.key});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListView(
    children: [
      const SurveyQuestion(
        title: ProfileStrings.nameTitle,
        message: ProfileStrings.nameMessage,
      ),
      NameForm(
        formKey: formKey,
        onSaved: ref.read(surveyProvider.notifier).saveName,
      ),
    ],
  );
}

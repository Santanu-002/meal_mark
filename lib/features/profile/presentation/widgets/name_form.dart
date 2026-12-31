import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/profile_name_field.dart';

/// Asks for the name to show in the app. Submit [formKey] to save it.
class NameForm extends ConsumerWidget {
  const NameForm({required this.formKey, required this.onSaved, super.key});

  final GlobalKey<FormState> formKey;
  final ValueChanged<String> onSaved;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Form(
    key: formKey,
    child: AsyncView(
      value: ref.watch(suggestedNameProvider),
      onRetry: () => ref.invalidate(suggestedNameProvider),
      loading: const ListSkeleton(count: 1),
      builder: (suggestion) => ProfileNameField(
        suggestion: suggestion,
        onSubmitted: formKey.submit,
        onSaved: onSaved,
      ),
    ),
  );
}

import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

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
      builder: (suggestion) => _NameField(
        suggestion: suggestion,
        onSubmitted: formKey.submit,
        onSaved: onSaved,
      ),
    ),
  );
}

class _NameField extends StatefulWidget {
  const _NameField({
    required this.suggestion,
    required this.onSubmitted,
    required this.onSaved,
  });

  final String? suggestion;
  final VoidCallback onSubmitted;
  final ValueChanged<String> onSaved;

  @override
  State<_NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<_NameField> {
  late final _name = TextEditingController(text: widget.suggestion);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  static String? _validate(String? name) {
    if (name.isNullOrBlank) return ProfileStrings.nameRequired;
    return Profile.isNameTooLong(name!.trim())
        ? ProfileStrings.nameTooLong
        : null;
  }

  @override
  Widget build(BuildContext context) => AppTextField(
    label: ProfileStrings.nameLabel,
    hint: ProfileStrings.nameHint,
    controller: _name,
    // With a name filled in, continuing takes one tap.
    autofocus: widget.suggestion == null,
    maxLength: Profile.maxNameLength,
    textInputAction: TextInputAction.done,
    autofillHints: const [AutofillHints.name],
    validator: _validate,
    onSubmitted: (_) => widget.onSubmitted(),
    onSaved: (name) => widget.onSaved(name!.trim()),
  );
}

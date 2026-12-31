import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// The name of the user, starting with a [suggestion].
class ProfileNameField extends StatefulWidget {
  const ProfileNameField({
    required this.suggestion,
    required this.onSubmitted,
    required this.onSaved,
    super.key,
  });

  final String? suggestion;
  final VoidCallback onSubmitted;
  final ValueChanged<String> onSaved;

  @override
  State<ProfileNameField> createState() => _ProfileNameFieldState();
}

class _ProfileNameFieldState extends State<ProfileNameField> {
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

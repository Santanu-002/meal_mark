import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_form.dart';
import 'package:meal_mark/features/profile/presentation/widgets/picture_field.dart';

/// Changes how the user appears in the app.
class ProfileSheet extends ConsumerStatefulWidget {
  const ProfileSheet({super.key});

  @override
  ConsumerState<ProfileSheet> createState() => _ProfileSheetState();
}

class _ProfileSheetState extends ConsumerState<ProfileSheet> {
  final _form = GlobalKey<FormState>();

  Future<void> _save(String name) async {
    final navigator = Navigator.of(context);
    await ref.read(profileSyncProvider.notifier).saveName(name);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    title: ProfileStrings.profile,
    children: [
      const PictureField(),
      NameForm(formKey: _form, onSaved: _save),
      AppButton(label: ProfileStrings.save, onPressed: _form.submit),
    ],
  );
}

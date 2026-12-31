import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_form.dart';

/// Changes the user's name.
class NameSheet extends ConsumerStatefulWidget {
  const NameSheet({super.key});

  @override
  ConsumerState<NameSheet> createState() => _NameSheetState();
}

class _NameSheetState extends ConsumerState<NameSheet> {
  final _form = GlobalKey<FormState>();

  Future<void> _save(String name) async {
    final navigator = context.navigator;
    await ref.read(profileSyncProvider.notifier).saveName(name);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    title: ProfileStrings.changeName,
    children: [
      NameForm(formKey: _form, onSaved: _save),
      AppButton(label: ProfileStrings.save, onPressed: _form.submit),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';

/// What is wrong, below the part of a form that it is about. Looks like the
/// error of a text field, and is read out.
class ErrorText extends StatelessWidget {
  const ErrorText(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Text(
      message,
      style: context.textTheme.bodySmall?.copyWith(
        color: context.colors.errorMessage.text,
      ),
    ),
  );
}

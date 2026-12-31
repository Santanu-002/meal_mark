import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_skeleton.dart';

/// Shimmers as a line of text until [text] is known.
class LoadingText extends StatelessWidget {
  const LoadingText(this.text, {this.style, this.textAlign, super.key});

  /// Null while it loads.
  final String? text;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => switch (text) {
    final text? => Text(text, style: style, textAlign: textAlign),
    null => AppSkeleton(
      // Never shown. Its length sets the width of the shimmer.
      child: Text('A short text', style: style, textAlign: textAlign),
    ),
  };
}

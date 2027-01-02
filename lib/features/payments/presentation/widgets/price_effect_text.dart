import 'package:material_ui/material_ui.dart';

/// Says what a new price does, from `MenuStrings.previewOf`, and reads it out
/// whenever that changes.
class PriceEffectText extends StatelessWidget {
  const PriceEffectText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Semantics(liveRegion: true, child: Text(text));
}

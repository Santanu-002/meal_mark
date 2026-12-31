import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

/// Says what a new price changes about meals that are marked already.
class PriceEffectText extends StatelessWidget {
  const PriceEffectText(this.effect, {super.key});

  /// Null while the price is not complete.
  final PriceEffect? effect;

  @override
  Widget build(BuildContext context) => switch (effect) {
    final effect? when effect.meals > 0 => Semantics(
      liveRegion: true,
      child: Text(MenuStrings.effectOf(effect)),
    ),
    _ => const SizedBox.shrink(),
  };
}

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

/// What saving a price would do. The effect is null if there are no meals yet.
typedef PricePreview = ({PriceEffect? effect, bool replacesOther});

/// Says what a new price replaces, and what it changes about meals that are
/// marked already.
class PriceEffectText extends StatelessWidget {
  const PriceEffectText._(this._text);

  /// Null if there is nothing to say, so that it leaves no gap. That is also
  /// while the price is not complete, without a [preview].
  static PriceEffectText? of(PricePreview? preview) {
    final text = [
      if (preview?.replacesOther ?? false) MenuStrings.replacesOther,
      if (preview?.effect case final effect?) MenuStrings.effectOf(effect),
    ].where((part) => part.isNotEmpty).join(' ');
    return text.isEmpty ? null : PriceEffectText._(text);
  }

  final String _text;

  @override
  Widget build(BuildContext context) =>
      Semantics(liveRegion: true, child: Text(_text));
}

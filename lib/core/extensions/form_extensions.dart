import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

extension FormKey on GlobalKey<FormState> {
  /// Shows the errors of the form's fields, and scrolls to the first. Returns
  /// whether there are none.
  bool validate() {
    final first = currentState!.validateGranularly().firstOrNull?.context;
    if (first == null) return true;
    AppHaptic.error.play();
    unawaited(
      Scrollable.ensureVisible(
        first,
        // In the middle, so that the label above it shows, too.
        alignment: 0.5,
        duration: first.hasNoAnimations
            ? Duration.zero
            : kThemeAnimationDuration,
      ),
    );
    return false;
  }

  /// Saves the form's fields if they have no errors.
  void submit() {
    if (validate()) currentState!.save();
  }
}

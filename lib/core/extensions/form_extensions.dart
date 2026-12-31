import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';

extension FormKey on GlobalKey<FormState> {
  /// Shows the errors of the form's fields. Returns whether there are none.
  bool validate() {
    final isValid = currentState!.validate();
    if (!isValid) AppHaptic.error.play();
    return isValid;
  }

  /// Saves the form's fields if they have no errors.
  void submit() {
    if (validate()) currentState!.save();
  }
}

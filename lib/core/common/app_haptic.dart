import 'package:flutter/services.dart';

/// The short vibrations of the app. The phone's touch feedback setting turns
/// them off.
enum AppHaptic {
  /// Pressing something that runs an action or opens something.
  tap(HapticFeedback.lightImpact),

  /// Changing a choice, such as a switch or a chip.
  selection(HapticFeedback.selectionClick),

  /// Something was completed.
  success(HapticFeedback.successNotification),

  /// About to remove something, or something needs attention.
  warning(HapticFeedback.warningNotification),

  /// Something failed or is not valid.
  error(HapticFeedback.errorNotification);

  const AppHaptic(this.play);

  final Future<void> Function() play;

  /// Plays before [action]. Null stays null, so that the button is disabled.
  VoidCallback? on(VoidCallback? action) => action == null
      ? null
      : () {
          play();
          action();
        };

  /// The same as [on], for an action that gets a value.
  ValueChanged<T>? onValue<T>(ValueChanged<T>? action) => action == null
      ? null
      : (value) {
          play();
          action(value);
        };
}

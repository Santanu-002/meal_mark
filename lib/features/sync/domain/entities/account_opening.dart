import 'package:equatable/equatable.dart';

/// Sequential steps while preparing an account on this device.
enum AccountOpeningStep { checking, downloading, saving, finishing }

/// Current step and overall progress (0 to 1) while opening an account.
class AccountOpeningProgress extends Equatable {
  const AccountOpeningProgress({
    this.step = AccountOpeningStep.checking,
    this.downloadProgress,
  });

  final AccountOpeningStep step;

  /// From 0 to 1 while [step] is [AccountOpeningStep.downloading].
  final double? downloadProgress;

  /// Overall progress from 0 to 1 across all steps.
  double get fraction => switch (step) {
    AccountOpeningStep.checking => 0.1,
    AccountOpeningStep.downloading => 0.15 + 0.55 * (downloadProgress ?? 0),
    AccountOpeningStep.saving => 0.8,
    AccountOpeningStep.finishing => 0.95,
  };

  /// Whether an account that has come this far has meals to bring back. Until
  /// then, it may be that of someone new.
  static bool isRestoring(num? fraction) =>
      (fraction ?? 0) > const AccountOpeningProgress().fraction;

  @override
  List<Object?> get props => [step, downloadProgress];
}

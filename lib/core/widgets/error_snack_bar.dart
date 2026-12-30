import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/error/app_exception.dart';

extension ErrorSnackBar on WidgetRef {
  /// Shows a snack bar whenever an action in [provider] fails.
  void showErrorsOf(ProviderListenable<AsyncValue<void>> provider) {
    listen(provider, (_, next) {
      if (next case AsyncError(:final error)) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(AppException.messageFor(error))));
      }
    });
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_snack_bar.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

extension ErrorSnackBar on WidgetRef {
  /// Shows a snack bar whenever an action in [provider] fails.
  void showErrorsOf(ProviderListenable<AsyncValue<void>> provider) {
    listen(provider, (_, next) {
      if (next case AsyncError(:final error)) {
        context.showSnackBar(
          AppFailure.fromException(error).message,
          type: AppSnackBarType.error,
        );
      }
    });
  }
}

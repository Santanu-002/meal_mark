import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Loads everything home shows. Startup waits for it behind the splash screen,
/// so that home opens complete.
final homeReadyProvider = Provider<AsyncValue<void>>((ref) {
  final today = ref.watch(todayProvider);

  return [
    ref.watch(vendorsProvider),
    ref.watch(mealPlanProvider(today.wholeMonth)),
    ref.watch(marksAroundProvider(today.monthAfter(0))),
    ref.watch(markHistoryProvider(today)),
    ref.watch(vendorPricesProvider),
    ref.watch(unconfirmedMarksProvider),
    ref.watch(hasGuestMealsProvider),
    ref.watch(paymentTermsProvider),
    ref.watch(accountsProvider),
    ref.watch(syncStatusProvider),
    ref.watch(profileProvider),
  ].whenAllLoaded(() {});
});

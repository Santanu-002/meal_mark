import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_notice_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_settings_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/guest_meals_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/holiday_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_notice_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/meal_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/meal_settings_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/price_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/repositories/guest_meals_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/holiday_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_notice_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_settings_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/price_repository.dart';

final mealRepositoryProvider = Provider<MealRepository>(
  (ref) =>
      MealRepositoryImpl(MealLocalDataSource(ref.watch(appDatabaseProvider))),
);

final markRepositoryProvider = Provider<MarkRepository>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return MarkRepositoryImpl(
    MarkLocalDataSource(database),
    MealLocalDataSource(database),
    HolidayLocalDataSource(database),
  );
});

final markNoticeRepositoryProvider = Provider<MarkNoticeRepository>(
  (ref) => MarkNoticeRepositoryImpl(
    MarkNoticeLocalDataSource(ref.watch(notificationServiceProvider)),
  ),
);

final holidayRepositoryProvider = Provider<HolidayRepository>(
  (ref) => HolidayRepositoryImpl(
    HolidayLocalDataSource(ref.watch(appDatabaseProvider)),
  ),
);

final priceRepositoryProvider = Provider<PriceRepository>(
  (ref) =>
      PriceRepositoryImpl(PriceLocalDataSource(ref.watch(appDatabaseProvider))),
);

final mealSettingsRepositoryProvider = Provider<MealSettingsRepository>(
  (ref) => MealSettingsRepositoryImpl(
    MealSettingsLocalDataSource(ref.watch(appPreferencesProvider)),
  ),
);

final guestMealsRepositoryProvider = Provider<GuestMealsRepository>(
  (ref) => GuestMealsRepositoryImpl(
    GuestMealsLocalDataSource(ref.watch(appDatabaseProvider)),
    MealSettingsLocalDataSource(ref.watch(appPreferencesProvider)),
  ),
);

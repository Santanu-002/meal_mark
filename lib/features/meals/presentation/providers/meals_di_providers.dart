import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/di/database_providers.dart';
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

final mealLocalDataSourceProvider = Provider<MealLocalDataSource>(
  (ref) => MealLocalDataSource(
    ref.watch(mealDbServiceProvider),
    ref.watch(vendorDbServiceProvider),
    ref.watch(holidayDbServiceProvider),
    ref.watch(markDbServiceProvider),
  ),
);

final markLocalDataSourceProvider = Provider<MarkLocalDataSource>(
  (ref) => MarkLocalDataSource(ref.watch(markDbServiceProvider)),
);

final holidayLocalDataSourceProvider = Provider<HolidayLocalDataSource>(
  (ref) => HolidayLocalDataSource(ref.watch(holidayDbServiceProvider)),
);

final priceLocalDataSourceProvider = Provider<PriceLocalDataSource>(
  (ref) => PriceLocalDataSource(ref.watch(priceDbServiceProvider)),
);

final mealSettingsLocalDataSourceProvider =
    Provider<MealSettingsLocalDataSource>(
      (ref) => MealSettingsLocalDataSource(ref.watch(appPreferencesProvider)),
    );

final guestMealsLocalDataSourceProvider = Provider<GuestMealsLocalDataSource>(
  (ref) => GuestMealsLocalDataSource(
    ref.watch(mealDbServiceProvider),
    ref.watch(syncTableDbServiceProvider),
    ref.watch(syncQueueDbServiceProvider),
  ),
);

final mealRepositoryProvider = Provider<MealRepository>(
  (ref) => MealRepositoryImpl(ref.watch(mealLocalDataSourceProvider)),
);

final markRepositoryProvider = Provider<MarkRepository>(
  (ref) => MarkRepositoryImpl(
    ref.watch(markLocalDataSourceProvider),
    ref.watch(mealLocalDataSourceProvider),
    ref.watch(holidayLocalDataSourceProvider),
  ),
);

final markNoticeRepositoryProvider = Provider<MarkNoticeRepository>(
  (ref) => MarkNoticeRepositoryImpl(
    MarkNoticeLocalDataSource(ref.watch(notificationServiceProvider)),
  ),
);

final holidayRepositoryProvider = Provider<HolidayRepository>(
  (ref) => HolidayRepositoryImpl(ref.watch(holidayLocalDataSourceProvider)),
);

final priceRepositoryProvider = Provider<PriceRepository>(
  (ref) => PriceRepositoryImpl(ref.watch(priceLocalDataSourceProvider)),
);

final mealSettingsRepositoryProvider = Provider<MealSettingsRepository>(
  (ref) => MealSettingsRepositoryImpl(
    ref.watch(mealSettingsLocalDataSourceProvider),
  ),
);

final guestMealsRepositoryProvider = Provider<GuestMealsRepository>(
  (ref) => GuestMealsRepositoryImpl(
    ref.watch(guestMealsLocalDataSourceProvider),
    ref.watch(mealSettingsLocalDataSourceProvider),
  ),
);

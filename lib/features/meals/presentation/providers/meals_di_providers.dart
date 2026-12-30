import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/guest_meals_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/meal_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/repositories/guest_meals_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_repository.dart';

final mealRepositoryProvider = Provider<MealRepository>(
  (ref) =>
      MealRepositoryImpl(MealLocalDataSource(ref.watch(appDatabaseProvider))),
);

final markRepositoryProvider = Provider<MarkRepository>(
  (ref) =>
      MarkRepositoryImpl(MarkLocalDataSource(ref.watch(appDatabaseProvider))),
);

final guestMealsRepositoryProvider = Provider<GuestMealsRepository>(
  (ref) => GuestMealsRepositoryImpl(
    GuestMealsLocalDataSource(ref.watch(appDatabaseProvider)),
  ),
);

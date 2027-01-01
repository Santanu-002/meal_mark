import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/database_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/payments/data/datasources/payment_local_datasource.dart';
import 'package:meal_mark/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:meal_mark/features/payments/domain/repositories/payment_repository.dart';

final paymentRepositoryProvider = Provider<PaymentRepository>(
  (ref) => PaymentRepositoryImpl(
    PaymentLocalDataSource(
      ref.watch(paymentDbServiceProvider),
      ref.watch(priceLocalDataSourceProvider),
      ref.watch(markLocalDataSourceProvider),
    ),
  ),
);

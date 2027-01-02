import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:meal_mark/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:meal_mark/features/auth/domain/repositories/auth_repository.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSource(
    ref.watch(supabaseAuthProvider),
    ref.watch(googleSignInProvider),
    ref.watch(connectionServiceProvider),
  ),
);

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>(
  (ref) => AuthLocalDataSource(ref.watch(appPreferencesProvider)),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    ref.watch(authRemoteDataSourceProvider),
    ref.watch(authLocalDataSourceProvider),
  ),
);

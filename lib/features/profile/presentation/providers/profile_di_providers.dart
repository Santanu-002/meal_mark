import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/di/database_providers.dart';
import 'package:meal_mark/core/di/network_providers.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_picker_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_remote_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/data/repositories/picture_repository_impl.dart';
import 'package:meal_mark/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:meal_mark/features/profile/domain/repositories/picture_repository.dart';
import 'package:meal_mark/features/profile/domain/repositories/profile_repository.dart';

final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>(
  (ref) => ProfileRemoteDataSource(ref.watch(dioProvider)),
);

final profileLocalDataSourceProvider = Provider<ProfileLocalDataSource>(
  (ref) => ProfileLocalDataSource(ref.watch(profileDbServiceProvider)),
);

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepositoryImpl(
    ref.watch(profileRemoteDataSourceProvider),
    ref.watch(profileLocalDataSourceProvider),
  ),
);

final pictureRemoteDataSourceProvider = Provider<PictureRemoteDataSource>(
  (ref) => PictureRemoteDataSource(ref.watch(supabaseStorageProvider)),
);

final pictureLocalDataSourceProvider = Provider<PictureLocalDataSource>(
  (ref) => PictureLocalDataSource(ref.watch(pictureDbServiceProvider)),
);

final picturePickerDataSourceProvider = Provider<PicturePickerLocalDataSource>(
  (ref) => PicturePickerLocalDataSource(ref.watch(imagePickerProvider)),
);

final pictureRepositoryProvider = Provider<PictureRepository>(
  (ref) => PictureRepositoryImpl(
    ref.watch(pictureRemoteDataSourceProvider),
    ref.watch(pictureLocalDataSourceProvider),
    ref.watch(picturePickerDataSourceProvider),
  ),
);

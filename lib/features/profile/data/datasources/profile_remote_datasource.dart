import 'package:dio/dio.dart';

import 'package:meal_mark/core/common/mixins/base_remote_datasource.dart';
import 'package:meal_mark/core/network/api/api_endpoints.dart';
import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/profile/data/models/profile_model.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

class ProfileRemoteDataSource with BaseRemoteDataSource {
  const ProfileRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Profile> getProfile({required Future<void> cancelled}) =>
      performApiCall(
        request: () =>
            _dio.get(ApiEndpoints.me, cancelToken: cancelTokenFrom(cancelled)),
        fromData: _fromJson,
      );

  Future<Profile> saveName(String name, {required Future<void> cancelled}) =>
      performApiCall(
        request: () => _dio.put(
          ApiEndpoints.me,
          data: {'display_name': name},
          cancelToken: cancelTokenFrom(cancelled),
        ),
        fromData: _fromJson,
      );

  static Profile _fromJson(Json json) => ProfileModel.fromJson(json).toEntity();
}

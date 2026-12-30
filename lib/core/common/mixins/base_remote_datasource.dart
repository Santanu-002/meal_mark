import 'dart:developer';

import 'package:dio/dio.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/network/model/api_response.dart';

/// Response unwrapping and error mapping for data sources that call the API.
mixin BaseRemoteDataSource {
  /// Returns the response's data, or throws an [AppException].
  Future<T> performApiCall<T>({
    required Future<Response<dynamic>> Function() request,
    required T Function(Json data) fromData,
  }) async {
    try {
      final response = await request();
      return ApiResponse.fromJson(response.data as Json, fromData).data;
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    } catch (error, stackTrace) {
      log('Unreadable response', error: error, stackTrace: stackTrace);
      throw const UnknownException();
    }
  }
}

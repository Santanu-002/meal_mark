import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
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
      throw _toException(error);
    } catch (error, stackTrace) {
      log('Unreadable response', error: error, stackTrace: stackTrace);
      throw const UnknownException();
    }
  }

  /// Stops a request when [cancelled] completes.
  CancelToken cancelTokenFrom(Future<void> cancelled) {
    final token = CancelToken();
    cancelled.then((_) => token.cancel()).ignore();
    return token;
  }

  /// Uses the message in the API's `{"error": {"message": ...}}` response.
  AppException _toException(DioException error) {
    final response = error.response;
    if (response == null) {
      // Such as a connection that closed halfway.
      final isConnection =
          error.type != DioExceptionType.unknown || error.error is IOException;
      return isConnection ? const NetworkException() : const UnknownException();
    }

    final message = switch (response.data) {
      {'error': {'message': final String message}} => message,
      _ => AppStrings.somethingWentWrong,
    };
    return switch (response.statusCode) {
      401 => UnauthorizedException(message),
      400 || 422 => ValidationException(message, fields: _fieldsOf(response)),
      404 => NotFoundException(message),
      426 => UpgradeRequiredException(message),
      _ => ServerException(message),
    };
  }

  static Map<String, String> _fieldsOf(Response<dynamic> response) =>
      switch (response.data) {
        {'error': {'details': final List<dynamic> details}} => {
          for (final detail in details)
            if (detail case {
              'field': final String field,
              'message': final String message,
            })
              field: message,
        },
        _ => const {},
      };
}

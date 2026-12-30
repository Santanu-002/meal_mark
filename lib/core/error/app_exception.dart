import 'package:dio/dio.dart';

import 'package:meal_mark/core/constants/app_strings.dart';

/// Thrown by data sources. Repositories turn it into an `AppFailure`.
sealed class AppException implements Exception {
  const AppException(this.message);

  /// Uses the message in the API's `{"error": {"message": ...}}` response.
  factory AppException.fromDio(DioException error) {
    final response = error.response;
    if (response == null) {
      return error.type == DioExceptionType.unknown
          ? const UnknownException()
          : const NetworkException();
    }

    final message = switch (response.data) {
      {'error': {'message': final String message}} => message,
      _ => AppStrings.somethingWentWrong,
    };
    return switch (response.statusCode) {
      401 => UnauthorizedException(message),
      400 || 422 => ValidationException(message),
      final statusCode => ServerException(message, statusCode: statusCode),
    };
  }

  /// Safe to show to the user.
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// The device could not reach the server.
final class NetworkException extends AppException {
  const NetworkException([super.message = AppStrings.noInternetConnection]);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException(super.message);
}

final class ValidationException extends AppException {
  const ValidationException(super.message);
}

final class ServerException extends AppException {
  const ServerException(super.message, {this.statusCode});

  final int? statusCode;
}

final class UnknownException extends AppException {
  const UnknownException([super.message = AppStrings.somethingWentWrong]);
}

import 'package:meal_mark/core/constants/app_strings.dart';

/// Thrown by data sources. Repositories turn it into an `AppFailure`.
sealed class AppException implements Exception {
  const AppException(this.message);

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
  const ValidationException(super.message, {this.fields = const {}});

  /// What is wrong with each field of the request, by its path.
  final Map<String, String> fields;
}

final class NotFoundException extends AppException {
  const NotFoundException(super.message);
}

/// The server no longer supports this version of the app.
final class UpgradeRequiredException extends AppException {
  const UpgradeRequiredException(super.message);
}

final class ServerException extends AppException {
  const ServerException(super.message);
}

final class UnknownException extends AppException {
  const UnknownException([super.message = AppStrings.somethingWentWrong]);
}

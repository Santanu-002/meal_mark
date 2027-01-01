import 'package:equatable/equatable.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/error/app_exception.dart';

/// Why something failed, for providers and screens. Made from an
/// [AppException] by repositories.
sealed class AppFailure extends Equatable {
  const AppFailure(this.message);

  factory AppFailure.fromException(Object error) => switch (error) {
    AppFailure() => error,
    NetworkException(:final message) => NetworkFailure(message),
    UnauthorizedException(:final message) => UnauthorizedFailure(message),
    ValidationException(:final message) => ValidationFailure(message),
    UpgradeRequiredException(:final message) => UpgradeRequiredFailure(message),
    NotFoundException(:final message) ||
    ServerException(:final message) => ServerFailure(message),
    UnknownException(:final message) => UnknownFailure(message),
    _ => const UnknownFailure(),
  };

  /// Safe to show to the user.
  final String message;

  @override
  List<Object?> get props => [message];
}

/// The device could not reach the server.
final class NetworkFailure extends AppFailure {
  const NetworkFailure([super.message = AppStrings.noInternetConnection]);
}

final class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure(super.message);
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);
}

/// The server no longer supports this version of the app.
final class UpgradeRequiredFailure extends AppFailure {
  const UpgradeRequiredFailure(super.message);
}

final class ServerFailure extends AppFailure {
  const ServerFailure(super.message);
}

final class UnknownFailure extends AppFailure {
  const UnknownFailure([super.message = AppStrings.somethingWentWrong]);
}

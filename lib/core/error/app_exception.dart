/// An expected failure with a message that is safe to show to the user.
class AppException implements Exception {
  const AppException(this.message);

  const AppException.network()
    : message = 'Could not connect. Check your internet and try again.';

  const AppException.unexpected()
    : message = 'Something went wrong. Please try again.';

  final String message;

  static String messageFor(Object error) => error is AppException
      ? error.message
      : const AppException.unexpected().message;

  @override
  String toString() => 'AppException: $message';
}

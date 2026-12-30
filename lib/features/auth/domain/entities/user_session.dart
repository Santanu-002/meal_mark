import 'package:equatable/equatable.dart';

/// Who is using the app.
sealed class UserSession extends Equatable {
  const UserSession();

  /// Whose data on this device to use, or null when signed out.
  String? get ownerId => null;

  @override
  List<Object?> get props => [];
}

final class SignedOut extends UserSession {
  const SignedOut();
}

/// Chose to skip sign-in. Exists only on this device.
final class Guest extends UserSession {
  const Guest();

  static const id = 'guest';

  @override
  String get ownerId => id;
}

final class SignedIn extends UserSession {
  const SignedIn(this.userId, {this.googleName});

  final String userId;
  final String? googleName;

  @override
  String get ownerId => userId;

  @override
  List<Object?> get props => [userId, googleName];
}

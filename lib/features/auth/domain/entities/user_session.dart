import 'package:equatable/equatable.dart';

/// Who is using the app.
sealed class UserSession extends Equatable {
  const UserSession();

  @override
  List<Object?> get props => [];
}

final class SignedOut extends UserSession {
  const SignedOut();
}

/// Chose to skip sign-in. Exists only on this device.
final class Guest extends UserSession {
  const Guest();
}

final class SignedIn extends UserSession {
  const SignedIn(this.userId, {this.googleName});

  final String userId;
  final String? googleName;

  @override
  List<Object?> get props => [userId, googleName];
}

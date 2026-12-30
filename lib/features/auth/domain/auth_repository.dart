abstract interface class AuthRepository {
  /// Emits the current state first, then every change.
  Stream<bool> watchSignedIn();

  /// Completes normally if the user closes the Google account picker.
  Future<void> signInWithGoogle();

  Future<void> signOut();
}

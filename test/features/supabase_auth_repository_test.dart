import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/data/supabase_auth_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MockAuth extends Mock implements GoTrueClient {}

class MockGoogle extends Mock implements GoogleSignIn {}

class MockAccount extends Mock implements GoogleSignInAccount {}

void main() {
  late MockAuth auth;
  late MockGoogle google;
  late SupabaseAuthRepository repository;

  setUp(() {
    auth = MockAuth();
    google = MockGoogle();
    repository = SupabaseAuthRepository(
      auth: auth,
      google: google,
      webClientId: 'web-client',
    );
    when(() => google.initialize(serverClientId: 'web-client'))
        .thenAnswer((_) async {});
  });

  Future<AuthResponse> supabaseSignIn() => auth.signInWithIdToken(
    provider: OAuthProvider.google,
    idToken: 'id-token',
  );

  void googleReturnsToken() {
    final account = MockAccount();
    when(() => account.authentication)
        .thenReturn(const GoogleSignInAuthentication(idToken: 'id-token'));
    when(() => google.authenticate()).thenAnswer((_) async => account);
  }

  void googleFailsWith(GoogleSignInExceptionCode code) =>
      when(() => google.authenticate())
          .thenThrow(GoogleSignInException(code: code));

  test('exchanges the Google token, initializing Google once', () async {
    googleReturnsToken();
    when(supabaseSignIn).thenAnswer((_) async => AuthResponse());

    await repository.signInWithGoogle();
    await repository.signInWithGoogle();

    verify(supabaseSignIn).called(2);
    verify(() => google.initialize(serverClientId: 'web-client')).called(1);
  });

  test('treats a closed account picker as normal', () async {
    googleFailsWith(GoogleSignInExceptionCode.canceled);

    await repository.signInWithGoogle();

    verifyNever(supabaseSignIn);
  });

  test('reports Google and Supabase failures as AppException', () async {
    googleFailsWith(GoogleSignInExceptionCode.unknownError);
    await expectLater(
      repository.signInWithGoogle(),
      throwsA(isA<AppException>()),
    );

    googleReturnsToken();
    when(supabaseSignIn).thenThrow(const AuthException('rejected'));
    await expectLater(
      repository.signInWithGoogle(),
      throwsA(isA<AppException>()),
    );
  });

  test('signs out of Supabase and Google', () async {
    when(() => auth.signOut()).thenAnswer((_) async {});
    when(() => google.signOut()).thenAnswer((_) async {});

    await repository.signOut();

    verify(() => auth.signOut()).called(1);
    verify(() => google.signOut()).called(1);
  });
}

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/services/connection/connection_service.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';

class MockAuth extends Mock implements GoTrueClient {}

class MockGoogle extends Mock implements GoogleSignIn {}

class MockConnection extends Mock implements ConnectionService {}

class MockAccount extends Mock implements GoogleSignInAccount {}

void main() {
  late MockAuth auth;
  late MockGoogle google;
  late MockConnection connection;
  late AuthRemoteDataSource source;

  setUp(() {
    auth = MockAuth();
    google = MockGoogle();
    connection = MockConnection();
    source = AuthRemoteDataSource(auth, google, connection);
    when(connection.isOnline).thenAnswer((_) async => true);
    when(() => google.signOut()).thenAnswer((_) async {});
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

  void googleFailsWith(GoogleSignInExceptionCode code, [String? description]) =>
      when(
        () => google.authenticate(),
      ).thenThrow(GoogleSignInException(code: code, description: description));

  Matcher failsWith(String message) => throwsA(
    isA<ServerException>().having((error) => error.message, '', message),
  );

  test('exchanges the Google token for a Supabase session', () async {
    googleReturnsToken();
    when(supabaseSignIn).thenAnswer((_) async => AuthResponse());

    await source.signInWithGoogle();

    verify(supabaseSignIn).called(1);
  });

  test('treats a closed account picker as normal', () async {
    for (final description in [null, 'activity is cancelled by the user.']) {
      googleFailsWith(GoogleSignInExceptionCode.canceled, description);
      await source.signInWithGoogle();
    }

    verifyNever(supabaseSignIn);
  });

  test('says so if Google refuses the app, which it calls canceled', () async {
    googleFailsWith(
      GoogleSignInExceptionCode.canceled,
      '[16] Account reauth failed.',
    );
    await expectLater(
      source.signInWithGoogle(),
      failsWith(AuthStrings.googleRefusedApp),
    );
  });

  test('says so if the phone has no Google account', () async {
    googleFailsWith(
      GoogleSignInExceptionCode.unknownError,
      'No credential available: No credentials available',
    );
    await expectLater(
      source.signInWithGoogle(),
      failsWith(AuthStrings.noGoogleAccount),
    );
  });

  test('does not let anyone choose an account without internet', () async {
    when(connection.isOnline).thenAnswer((_) async => false);

    await expectLater(
      source.signInWithGoogle(),
      throwsA(isA<NetworkException>()),
    );
    verifyNever(() => google.authenticate());
  });

  testWidgets('does not wait forever for an answer', (tester) async {
    googleReturnsToken();
    when(supabaseSignIn).thenAnswer((_) => Completer<AuthResponse>().future);

    Object? error;
    unawaited(source.signInWithGoogle().catchError((e) => error = e));
    await tester.pump();
    await tester.pump(const Duration(seconds: 21));
    expect(error, isA<NetworkException>());
  });

  test('reports Google and Supabase failures', () async {
    googleFailsWith(GoogleSignInExceptionCode.unknownError);
    await expectLater(
      source.signInWithGoogle(),
      throwsA(isA<ServerException>()),
    );

    googleReturnsToken();
    when(supabaseSignIn).thenThrow(AuthRetryableFetchException());
    await expectLater(
      source.signInWithGoogle(),
      throwsA(isA<NetworkException>()),
    );
  });

  test('signs out while offline', () async {
    when(() => auth.signOut()).thenThrow(AuthRetryableFetchException());

    await source.signOut();

    verify(() => google.signOut()).called(1);
  });

  testWidgets('does not wait long to sign out on a poor connection', (
    tester,
  ) async {
    when(() => auth.signOut()).thenAnswer((_) => Completer<void>().future);

    var isDone = false;
    unawaited(source.signOut().then((_) => isDone = true));
    await tester.pump(const Duration(seconds: 6));

    expect(isDone, isTrue);
    verify(() => google.signOut()).called(1);
  });

  test('knows the name from Google', () {
    when(() => auth.currentUser).thenReturn(
      const User(
        id: '1',
        appMetadata: {},
        userMetadata: {'full_name': 'Asha Roy'},
        aud: 'authenticated',
        createdAt: '',
      ),
    );

    expect(source.session, const SignedIn('1', googleName: 'Asha Roy'));
  });

  test('stays signed in when a refresh fails offline', () {
    when(() => auth.onAuthStateChange).thenAnswer(
      (_) => Stream.fromFutures([
        Future.value(const AuthState(AuthChangeEvent.initialSession, null)),
        Future.error(AuthRetryableFetchException()),
      ]),
    );

    expect(source.watchSession(), emitsInOrder([null, emitsDone]));
  });
}

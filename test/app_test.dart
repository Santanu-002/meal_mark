import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meal_mark/app.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/auth/domain/auth_repository.dart';
import 'package:meal_mark/features/auth/presentation/auth_providers.dart';
import 'package:meal_mark/features/profile/domain/profile.dart';
import 'package:meal_mark/features/profile/domain/profile_repository.dart';
import 'package:meal_mark/features/profile/presentation/profile_providers.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockAuthRepository auth;
  late MockProfileRepository profiles;

  setUp(() {
    auth = MockAuthRepository();
    profiles = MockProfileRepository();
  });

  Future<void> pumpApp(WidgetTester tester, {required bool signedIn}) async {
    when(() => auth.watchSignedIn()).thenAnswer((_) => Stream.value(signedIn));
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          authRepositoryProvider.overrideWithValue(auth),
          profileRepositoryProvider.overrideWithValue(profiles),
        ],
        child: const MealMarkApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows why sign-in failed', (tester) async {
    when(() => auth.signInWithGoogle())
        .thenAnswer((_) async => throw const AppException('No connection'));
    await pumpApp(tester, signedIn: false);

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  });

  testWidgets('greets a signed-in user and signs out', (tester) async {
    when(() => profiles.getProfile())
        .thenAnswer((_) async => const Profile(id: '1', name: 'Asha'));
    when(() => auth.signOut()).thenAnswer((_) async {});
    await pumpApp(tester, signedIn: true);

    expect(find.text('Hello, Asha!'), findsOneWidget);

    await tester.tap(find.text('Sign out'));
    verify(() => auth.signOut()).called(1);
  });

  testWidgets('retries a failed profile request', (tester) async {
    when(() => profiles.getProfile())
        .thenAnswer((_) async => throw const AppException('Offline'));
    await pumpApp(tester, signedIn: true);
    expect(find.text('Offline'), findsOneWidget);

    when(() => profiles.getProfile())
        .thenAnswer((_) async => const Profile(id: '1', name: 'Asha'));
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Asha!'), findsOneWidget);
  });
}

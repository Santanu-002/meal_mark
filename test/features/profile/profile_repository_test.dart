import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:meal_mark/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

class MockRemote extends Mock implements ProfileRemoteDataSource {}

void main() {
  const asha = Profile(id: '1', displayName: 'Asha');
  const ash = Profile(id: '1', displayName: 'Ash');
  late MockRemote remote;
  late ProfileRepositoryImpl repository;

  Future<Result<Unit>> sync() =>
      repository.sync('1', cancelled: Completer<void>().future);

  Future<Profile?> stored(String userId) => repository.watch(userId).first;

  setUpAll(() => registerFallbackValue(Future<void>.value()));

  setUp(() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    remote = MockRemote();
    repository = ProfileRepositoryImpl(
      remote,
      ProfileLocalDataSource(database),
    );
    when(() => remote.getProfile(cancelled: any(named: 'cancelled')))
        .thenAnswer((_) async => asha);
  });

  test('keeps the synced profile for offline use', () async {
    expect(await stored('1'), isNull);

    await sync();

    expect(await stored('1'), asha);
    expect(await stored('another user'), isNull);
  });

  group('the name of a guest', () {
    setUp(() async {
      await repository.saveName(Guest.id, 'Ravi');
      when(() => remote.saveName('Ravi', cancelled: any(named: 'cancelled')))
          .thenAnswer((_) async => const Profile(id: '1', displayName: 'Ravi'));
    });

    test('stays theirs until it is given to an account', () async {
      await sync();

      expect((await stored(Guest.id))?.displayName, 'Ravi');
      expect(await stored('1'), asha);
    });

    test('replaces the one of the account', () async {
      await sync();
      expect(await repository.moveGuestName('1', replaces: true), isTrue);
      expect(await stored(Guest.id), isNull);
      expect((await stored('1'))?.displayName, 'Ravi');

      await sync();
      verify(() => remote.saveName('Ravi', cancelled: any(named: 'cancelled')))
          .called(1);
    });

    test('is dropped if the account keeps its own', () async {
      await sync();
      expect(await repository.moveGuestName('1', replaces: false), isFalse);

      expect(await stored(Guest.id), isNull);
      expect(await stored('1'), asha);
    });

    test('is used if the account has none', () async {
      when(() => remote.getProfile(cancelled: any(named: 'cancelled')))
          .thenAnswer((_) async => const Profile(id: '1'));
      await sync();
      expect(await repository.moveGuestName('1', replaces: false), isTrue);

      expect((await stored('1'))?.displayName, 'Ravi');
    });

    test('comes back on signing out', () async {
      await sync();
      await repository.copyToGuest('1');

      expect((await stored(Guest.id))?.displayName, 'Asha');
    });
  });

  test('tells listeners about changes', () async {
    final changes = expectLater(
      repository.watch('1'),
      emitsInOrder([null, asha, ash]),
    );
    await pumpEventQueue();
    await sync();
    await pumpEventQueue();
    await repository.saveName('1', 'Ash');
    await changes;
  });

  test('saves a name offline and sends it on the next sync', () async {
    await sync();
    when(() => remote.saveName('Ash', cancelled: any(named: 'cancelled')))
        .thenThrow(const NetworkException());
    await repository.saveName('1', 'Ash');
    final offline = await sync();

    expect(offline.getLeft().toNullable(), const NetworkFailure());
    expect(await stored('1'), ash);

    when(() => remote.saveName('Ash', cancelled: any(named: 'cancelled')))
        .thenAnswer((_) async => ash);
    when(() => remote.getProfile(cancelled: any(named: 'cancelled')))
        .thenAnswer((_) async => ash);
    await sync();
    await sync();

    verify(() => remote.saveName('Ash', cancelled: any(named: 'cancelled')))
        .called(2);
    verify(() => remote.getProfile(cancelled: any(named: 'cancelled')))
        .called(2);
  });

  test('does not lose a name saved during a sync', () async {
    await sync();
    when(() => remote.getProfile(cancelled: any(named: 'cancelled')))
        .thenAnswer((_) async {
          await repository.saveName('1', 'Ash');
          return asha;
        });

    await sync();

    expect(await stored('1'), ash);
  });
}

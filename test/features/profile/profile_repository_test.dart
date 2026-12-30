import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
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

  Future<Profile?> stored(String userId) => repository.watch(userId).first;

  setUp(() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    remote = MockRemote();
    repository = ProfileRepositoryImpl(
      remote,
      ProfileLocalDataSource(database),
    );
    when(() => remote.getProfile()).thenAnswer((_) async => asha);
  });

  test('keeps the synced profile for offline use', () async {
    expect(await stored('1'), isNull);

    await repository.sync('1');

    expect(await stored('1'), asha);
    expect(await stored('another user'), isNull);
  });

  test('tells listeners about changes', () async {
    final changes = expectLater(
      repository.watch('1'),
      emitsInOrder([null, asha, ash]),
    );
    await pumpEventQueue();
    await repository.sync('1');
    await pumpEventQueue();
    await repository.saveName('1', 'Ash');
    await changes;
  });

  test('saves a name offline and sends it on the next sync', () async {
    await repository.sync('1');
    when(() => remote.saveName('Ash')).thenThrow(const NetworkException());
    await repository.saveName('1', 'Ash');
    final offline = await repository.sync('1');

    expect(offline.getLeft().toNullable(), const NetworkFailure());
    expect(await stored('1'), ash);

    when(() => remote.saveName('Ash')).thenAnswer((_) async => ash);
    when(() => remote.getProfile()).thenAnswer((_) async => ash);
    await repository.sync('1');
    await repository.sync('1');

    verify(() => remote.saveName('Ash')).called(2);
    verify(() => remote.getProfile()).called(2);
  });

  test('does not lose a name saved during a sync', () async {
    await repository.sync('1');
    when(() => remote.getProfile()).thenAnswer((_) async {
      await repository.saveName('1', 'Ash');
      return asha;
    });

    await repository.sync('1');

    expect(await stored('1'), ash);
  });
}

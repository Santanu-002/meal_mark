import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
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

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    remote = MockRemote();
    repository = ProfileRepositoryImpl(
      remote,
      ProfileLocalDataSource(
        AppPreferences(await SharedPreferences.getInstance()),
      ),
    );
  });

  test('keeps the synced profile for offline use', () async {
    when(() => remote.getProfile()).thenAnswer((_) async => asha);
    expect(repository.getLocal('1'), isNull);

    await repository.sync('1');

    expect(repository.getLocal('1'), asha);
    expect(repository.getLocal('another user'), isNull);
  });

  test('saves a name offline and sends it on the next sync', () async {
    when(() => remote.saveName('Ash')).thenThrow(const NetworkException());
    await repository.saveName(asha, 'Ash');
    final offline = await repository.sync('1');

    expect(offline.getLeft().toNullable(), const NetworkFailure());
    expect(repository.getLocal('1'), ash);

    when(() => remote.saveName('Ash')).thenAnswer((_) async => ash);
    when(() => remote.getProfile()).thenAnswer((_) async => ash);
    await repository.sync('1');
    await repository.sync('1');

    verify(() => remote.saveName('Ash')).called(2);
    verify(() => remote.getProfile()).called(1);
  });

  test('does not lose a name saved during a sync', () async {
    when(() => remote.getProfile()).thenAnswer((_) async {
      await repository.saveName(asha, 'Ash');
      return asha;
    });

    final result = await repository.sync('1');

    expect(result.toNullable(), ash);
    expect(repository.getLocal('1'), ash);
  });
}

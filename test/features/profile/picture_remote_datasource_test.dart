import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_remote_datasource.dart';

class MockStorage extends Mock implements SupabaseStorageClient {}

class MockFiles extends Mock implements StorageFileApi {}

void main() {
  final picture = Uint8List.fromList([1, 2, 3]);
  late MockFiles files;
  late PictureRemoteDataSource source;

  setUpAll(() => registerFallbackValue(const FileOptions()));

  setUp(() {
    files = MockFiles();
    final storage = MockStorage();
    when(() => storage.from('avatars')).thenReturn(files);
    source = PictureRemoteDataSource(storage);
  });

  FileObject file(String name, String updatedAt) =>
      FileObject.fromJson({'name': name, 'updated_at': updatedAt});

  test('knows which picture an account has', () async {
    when(() => files.list(path: '1')).thenAnswer((_) async => []);
    expect(await source.getVersion('1'), isNull);

    when(() => files.list(path: '1'))
        .thenAnswer((_) async => [file('avatar', '2026-12-31')]);
    expect(await source.getVersion('1'), '2026-12-31');
  });

  test('replaces the picture before', () async {
    when(
      () => files.uploadBinary(
        any(),
        picture,
        fileOptions: any(named: 'fileOptions'),
      ),
    ).thenAnswer((_) async => '');

    await source.upload('1', picture);

    final options =
        verify(
              () => files.uploadBinary(
                '1/avatar',
                picture,
                fileOptions: captureAny(named: 'fileOptions'),
              ),
            ).captured.single
            as FileOptions;
    expect(options.upsert, isTrue);
    expect(options.contentType, 'image/jpeg');
  });

  test('never gets an older picture from a cache', () async {
    when(() => files.download('1/avatar', cacheNonce: '2026-12-31'))
        .thenAnswer((_) async => picture);

    expect(await source.download('1', version: '2026-12-31'), picture);
  });

  test('removes the picture', () async {
    when(() => files.remove(['1/avatar'])).thenAnswer((_) async => []);

    await source.remove('1');

    verify(() => files.remove(['1/avatar'])).called(1);
  });

  final failures = <String, (StorageException, Matcher)>{
    'a refusal': (
      const StorageException('Unauthorized', statusCode: '403'),
      isA<ServerException>(),
    ),
    'a lost connection': (
      const StorageException('offline', statusCode: 'ClientException'),
      isA<NetworkException>(),
    ),
  };
  for (final MapEntry(key: name, value: (error, exception))
      in failures.entries) {
    test('turns $name into a typed exception', () {
      when(() => files.list(path: '1')).thenThrow(error);

      expect(source.getVersion('1'), throwsA(exception));
    });
  }
}

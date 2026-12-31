import 'dart:async';
import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/error/app_exception.dart';

/// Keeps one picture for each account in Supabase, where a new one replaces the
/// one before. The bucket's rules let users reach only their own.
class PictureRemoteDataSource {
  const PictureRemoteDataSource(this._storage);

  static const _bucket = 'avatars';
  static const _name = 'avatar';
  static const _timeout = Duration(seconds: 30);

  final SupabaseStorageClient _storage;

  StorageFileApi get _files => _storage.from(_bucket);

  /// Changes with each upload. Null if there is no picture.
  Future<String?> getVersion(String userId) => _run(() async {
    final files = await _files.list(path: userId);
    return files.where((file) => file.name == _name).firstOrNull?.updatedAt;
  });

  Future<Uint8List> download(String userId, {required String version}) => _run(
    // Supabase may answer with the picture before this one otherwise.
    () => _files.download(_pathOf(userId), cacheNonce: version),
  );

  Future<void> upload(String userId, Uint8List bytes) => _run(
    () => _files.uploadBinary(
      _pathOf(userId),
      bytes,
      fileOptions: const FileOptions(contentType: 'image/jpeg', upsert: true),
    ),
  );

  Future<void> remove(String userId) =>
      _run(() => _files.remove([_pathOf(userId)]));

  static String _pathOf(String userId) => '$userId/$_name';

  Future<T> _run<T>(Future<T> Function() request) async {
    try {
      return await request().timeout(_timeout);
    } on TimeoutException {
      throw const NetworkException();
    } on StorageException catch (error) {
      // Without an answer, the status is the name of what went wrong.
      throw int.tryParse(error.statusCode ?? '') == null
          ? const NetworkException()
          : const ServerException(AppStrings.somethingWentWrong);
    }
  }
}

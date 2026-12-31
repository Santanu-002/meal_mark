import 'dart:typed_data';

import 'package:meal_mark/features/profile/data/datasources/picture_remote_datasource.dart';

/// Keeps one picture for each account, as the bucket does.
class FakePictureServer implements PictureRemoteDataSource {
  final pictures = <String, ({Uint8List bytes, String version})>{};
  final requests = <String>[];
  var _version = 0;

  /// Called before each request, such as to fail.
  Future<void> Function(String request)? before;

  /// As another phone would.
  void put(String userId, Uint8List bytes) =>
      pictures[userId] = (bytes: bytes, version: '${++_version}');

  Future<T> _answer<T>(String request, T Function() action) async {
    requests.add(request);
    await before?.call(request);
    return action();
  }

  @override
  Future<String?> getVersion(String userId) =>
      _answer('version', () => pictures[userId]?.version);

  @override
  Future<Uint8List> download(String userId, {required String version}) =>
      _answer('download', () => pictures[userId]!.bytes);

  @override
  Future<void> upload(String userId, Uint8List bytes) =>
      _answer('upload', () => put(userId, bytes));

  @override
  Future<void> remove(String userId) =>
      _answer('remove', () => pictures.remove(userId));
}

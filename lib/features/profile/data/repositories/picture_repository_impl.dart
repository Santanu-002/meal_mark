import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_picker_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_remote_datasource.dart';
import 'package:meal_mark/features/profile/data/models/stored_picture.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';
import 'package:meal_mark/features/profile/domain/repositories/picture_repository.dart';

class PictureRepositoryImpl implements PictureRepository {
  const PictureRepositoryImpl(this._remote, this._local, this._picker);

  final PictureRemoteDataSource _remote;
  final PictureLocalDataSource _local;
  final PicturePickerLocalDataSource _picker;

  @override
  Stream<Uint8List?> watch(String ownerId) => _local.watchPicture(ownerId);

  @override
  Stream<bool> watchIsUnsent(String ownerId) => _local.watchIsUnsent(ownerId);

  @override
  Future<Result<Unit>> choose(String ownerId, PictureSource source) =>
      _savePicked(ownerId, () => _picker.pick(source));

  @override
  Future<Result<Unit>> saveLost(String ownerId) =>
      _savePicked(ownerId, _picker.takeLost);

  Future<Result<Unit>> _savePicked(
    String ownerId,
    Future<Uint8List?> Function() pick,
  ) => runCatchingUnit(() async {
    if (await pick() case final picture?) {
      await _local.saveUnsent(ownerId, picture);
    }
  });

  @override
  Future<void> remove(String ownerId) => _local.saveUnsent(ownerId, null);

  @override
  Future<void> moveGuestPicture(String ownerId, {required bool replaces}) =>
      _local.moveGuestPicture(ownerId, replaces: replaces);

  @override
  Future<void> resolve(String ownerId, {required bool replaces}) =>
      _local.resolve(ownerId, replaces: replaces);

  @override
  Future<void> copyToGuest(String ownerId) => _local.copyToGuest(ownerId);

  @override
  Future<Result<Unit>> sync(
    String ownerId, {
    required Future<void> cancelled,
  }) => runCatchingUnit(() async {
    var isCancelled = false;
    cancelled.then((_) => isCancelled = true).ignore();

    // It may change again while it is sent.
    var stored = await _local.getPicture(ownerId);
    while (stored != null && stored.isUnsent && !isCancelled) {
      await _send(ownerId, stored, () => isCancelled);
      stored = await _local.getPicture(ownerId);
    }
    if (!isCancelled) await _receive(ownerId, stored, () => isCancelled);
  });

  /// Sends [picture], or removes the account's if that has no bytes.
  Future<void> _send(
    String ownerId,
    StoredPicture picture,
    bool Function() isCancelled,
  ) async {
    final bytes = picture.bytes;
    if (bytes == null) {
      await _remote.remove(ownerId);
    } else {
      await _remote.upload(ownerId, bytes);
    }
    final version = await _remote.getVersion(ownerId);
    if (isCancelled()) return;
    await _local.saveSynced(
      ownerId,
      bytes,
      version: version,
      replaced: picture,
    );
  }

  Future<void> _receive(
    String ownerId,
    StoredPicture? stored,
    bool Function() isCancelled,
  ) async {
    final version = await _remote.getVersion(ownerId);
    // After signing out, the account seems to have no picture.
    if (isCancelled()) return;
    if (version == null && stored != null && stored.version == null) {
      // The guest's, and the account has none of its own.
      return _send(ownerId, stored, isCancelled);
    }
    if (version == stored?.version) return;

    final bytes = version == null
        ? null
        : await _remote.download(ownerId, version: version);
    if (isCancelled()) return;
    await _local.saveSynced(ownerId, bytes, version: version, replaced: stored);
  }
}

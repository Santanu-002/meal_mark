import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';

/// The user's picture. It stays on this device until [sync] is called, which
/// only happens for an account that syncs.
abstract interface class PictureRepository {
  /// Emits the picture on this device now and on every change.
  Stream<Uint8List?> watch(String ownerId);

  /// Whether the next [sync] has something to send.
  Stream<bool> watchIsUnsent(String ownerId);

  /// Lets the user pick a picture, and saves it unless they pick none.
  Future<Result<Unit>> choose(String ownerId, PictureSource source);

  /// Saves what the user picked just before Android closed the app, if
  /// anything.
  Future<Result<Unit>> saveLost(String ownerId);

  Future<void> remove(String ownerId);

  /// Gives the guest's picture to an account, and the next [sync] sends it. If
  /// the account has one already, that stays unless the guest's [replaces] it.
  Future<void> moveGuestPicture(String ownerId, {required bool replaces});

  /// Lets the next [sync] replace the account's picture with that on this device,
  /// or else the other way round. If only one has a picture, that stays.
  Future<void> resolve(String ownerId, {required bool replaces});

  /// Copies an account's picture to guest on this device before sign-out.
  Future<void> copyToGuest(String ownerId);

  /// Sends what the user changed here, or else gets what they changed on
  /// another device. Stops when [cancelled] completes, as the user has changed.
  Future<Result<Unit>> sync(String ownerId, {required Future<void> cancelled});
}

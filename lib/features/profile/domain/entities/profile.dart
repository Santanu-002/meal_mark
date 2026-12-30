import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String id,
    String? email,
    String? googleName,

    /// Null until the user completes registration.
    String? displayName,
  }) = _Profile;

  const Profile._();

  static const maxNameLength = 50;

  bool get isRegistered => displayName != null;
}

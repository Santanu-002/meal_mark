import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String id,
    String? email,

    /// Null until the user completes registration.
    String? displayName,
  }) = _Profile;

  const Profile._();

  static const maxNameLength = 50;

  /// Counts as the API does: some letters and emoji are several characters.
  static bool isNameTooLong(String name) => name.runes.length > maxNameLength;

  bool get isRegistered => displayName != null;

  String? get firstName => displayName?.trim().split(RegExp(r'\s+')).first;
}

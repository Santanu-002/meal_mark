import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/profile/domain/entities/profile.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

/// A [Profile] as the API sends it.
@freezed
abstract class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    required String id,
    String? email,
    String? googleName,
    String? displayName,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  const ProfileModel._();

  Profile toEntity() => Profile(
    id: id,
    email: email,
    googleName: googleName,
    displayName: displayName,
  );
}

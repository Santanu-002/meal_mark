import 'dart:convert';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/profile/data/models/profile_model.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Keeps each user's profile on this device, with any name not yet sent.
class ProfileLocalDataSource {
  const ProfileLocalDataSource(this._preferences);

  final AppPreferences _preferences;

  Profile? getProfile(String userId) {
    final json = _preferences.profile(userId);
    if (json == null) return null;
    return ProfileModel.fromJson(jsonDecode(json) as Json).toEntity();
  }

  String? getUnsentName(String userId) => _preferences.unsentName(userId);

  Future<void> saveSynced(Profile profile) async {
    await _saveProfile(profile);
    await _preferences.clearUnsentName(profile.id);
  }

  Future<void> saveUnsent(Profile profile) async {
    await _preferences.setUnsentName(profile.id, profile.displayName!);
    await _saveProfile(profile);
  }

  Future<void> _saveProfile(Profile profile) => _preferences.setProfile(
    profile.id,
    jsonEncode(ProfileModel.fromEntity(profile)),
  );
}

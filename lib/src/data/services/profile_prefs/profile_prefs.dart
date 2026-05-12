// Local-storage layer for user profile overrides.
//
// The backend `/profile/me` endpoint returns whatever it has on file — but
// fresh signups don't always come back with name / phone / DOB / gender
// because those aren't all required by the signup form. To let users
// fill those in themselves (and pick an avatar) without waiting on a
// backend endpoint, we persist edits locally in shared_preferences.
//
// The Profile screen reads these on mount and merges them with the
// UserModel returned by the API — local values take precedence so the
// user sees what they typed.
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class ProfilePrefs {
  ProfilePrefs._();

  static const _avatarKey = 'emp_profile_avatar';
  static const _nameKey = 'emp_profile_name';
  static const _phoneKey = 'emp_profile_phone';
  static const _dobKey = 'emp_profile_dob';
  static const _genderKey = 'emp_profile_gender';

  /// Default avatar shown when the user hasn't picked one yet.
  static const defaultAvatar = '🧑‍🎓';

  /// Human-only avatar options. Three career flavours (graduate, medic,
  /// scientist) plus a generic person, each available in
  /// neutral / man / woman to cover the user base.
  static const avatars = <String>[
    '🧑‍🎓', '👨‍🎓', '👩‍🎓',
    '🧑‍⚕️', '👨‍⚕️', '👩‍⚕️',
    '🧑‍🔬', '👨‍🔬', '👩‍🔬',
    '🧑', '👨', '👩',
  ];

  static Future<String> getAvatar() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_avatarKey);
      if (saved == null) return defaultAvatar;
      // Migration guard: earlier builds offered animal/icon emoji which
      // were dropped to make the picker human-only. If a user's saved
      // pick isn't in the current list, fall back to the default emoji.
      return avatars.contains(saved) ? saved : defaultAvatar;
    } catch (e) {
      log('ProfilePrefs.getAvatar: $e');
      return defaultAvatar;
    }
  }

  static Future<Map<String, String?>> getOverrides() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'name': prefs.getString(_nameKey),
        'phone': prefs.getString(_phoneKey),
        'dob': prefs.getString(_dobKey),
        'gender': prefs.getString(_genderKey),
      };
    } catch (e) {
      log('ProfilePrefs.getOverrides: $e');
      return {'name': null, 'phone': null, 'dob': null, 'gender': null};
    }
  }

  static Future<void> save({
    String? avatar,
    String? name,
    String? phone,
    String? dob,
    String? gender,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (avatar != null) await prefs.setString(_avatarKey, avatar);
      if (name != null) await prefs.setString(_nameKey, name);
      if (phone != null) await prefs.setString(_phoneKey, phone);
      if (dob != null) await prefs.setString(_dobKey, dob);
      if (gender != null) await prefs.setString(_genderKey, gender);
    } catch (e) {
      log('ProfilePrefs.save: $e');
    }
  }

  static Future<void> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_avatarKey);
      await prefs.remove(_nameKey);
      await prefs.remove(_phoneKey);
      await prefs.remove(_dobKey);
      await prefs.remove(_genderKey);
    } catch (e) {
      log('ProfilePrefs.clear: $e');
    }
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Shared prefs provider
final SharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    "Shared pref lai hami le main.dart ma initialze garinchy, so timi dhuka basa ma dinxuu",
  );
});

// provider
final userSessionServiceProvider = Provider<UserSessionService>((ref) {
  return UserSessionService(prefs: ref.read(SharedPreferencesProvider));
});

class UserSessionService {
  final SharedPreferences _prefs;

  UserSessionService({required SharedPreferences prefs}) : _prefs = prefs;

  // keys for string data
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserName = 'username';
  static const String _keyUserPhoneNumber = 'user_phone_number';
  static const String _keyFullName = 'user_fullName';
  static const String _keyUserBatchId = 'user_batch_id';
  static const String _keyUserProfilePictureUrl = 'user_profile_picture_url';

  // store user session data
  Future<void> saveUserSession({
    required bool isLoggedIn,
    required String userId,
    required String userEmail,
    required String username,
    required String? userPhoneNumber,
    required String fullName,
    required String? userBatchId,
    required String? userProfilePicture,
  }) async {
    await _prefs.setBool(_keyIsLoggedIn, true);
    await _prefs.setString(_keyUserId, userId);
    await _prefs.setString(_keyUserEmail, userEmail);
    await _prefs.setString(_keyUserName, username);
    if (userPhoneNumber != null) {
      await _prefs.setString(_keyUserPhoneNumber, userPhoneNumber);
    }
    if (userBatchId != null) {
      await _prefs.setString(_keyUserBatchId, userBatchId);
    }
    if (userProfilePicture != null) {
      await _prefs.setString(_keyUserProfilePictureUrl, userProfilePicture);
    }
    await _prefs.setString(_keyFullName, fullName);
  }

  // clear user session data
  Future<void> clearUserSession() async {
    await _prefs.remove(_keyIsLoggedIn);
    await _prefs.remove(_keyUserId);
    await _prefs.remove(_keyUserEmail);
    await _prefs.remove(_keyUserName);
    await _prefs.remove(_keyUserPhoneNumber);
    await _prefs.remove(_keyFullName);
    await _prefs.remove(_keyUserBatchId);
    await _prefs.remove(_keyUserProfilePictureUrl);
  }

  bool isLoggedIn() {
    return _prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  String? getUserId() => _prefs.getString(_keyUserId);
  String? getUserEmail() => _prefs.getString(_keyUserEmail);
  String? getUsername() => _prefs.getString(_keyUserName);
  String? getUserPhoneNumber() => _prefs.getString(_keyUserPhoneNumber);
  String? getFullName() => _prefs.getString(_keyFullName);
  String? getUserBatchId() => _prefs.getString(_keyUserBatchId);
  String? getUserProfilePictureUrl() =>
      _prefs.getString(_keyUserProfilePictureUrl);
}

import 'package:shared_preferences/shared_preferences.dart';

class AuthStorage {
  static const String _keyLoggedIn = 'isLoggedIn';
  static const String _keyUsername = 'username';

  static Future<void> login(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, true);
    await prefs.setString(_keyUsername, username);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLoggedIn);
    await prefs.remove(_keyUsername);
  }

  static Future<String?> getLoggedInUsername() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(_keyLoggedIn) ?? false;
    if (!loggedIn) {
      return null;
    }
    return prefs.getString(_keyUsername);
  }
}

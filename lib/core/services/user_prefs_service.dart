import 'package:shared_preferences/shared_preferences.dart';

class UserPrefsService {
  static const _keyRegistered = 'user_registered';
  static const _keyName = 'user_name';
  static const _keyGender = 'user_gender';

  Future<bool> isRegistered() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyRegistered) ?? false;
  }

  Future<void> saveUser({required String name, required String gender}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyRegistered, true);
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyGender, gender);
  }

  Future<String?> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyName);
  }

  Future<String?> getGender() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyGender);
  }
}

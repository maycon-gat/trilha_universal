import 'package:shared_preferences/shared_preferences.dart';

/// Serviço singleton para persistência de dados do usuário.
/// Utiliza SharedPreferences como armazenamento local.
class UserPrefsService {
  static final UserPrefsService _instance = UserPrefsService._internal();
  static SharedPreferences? _prefs;

  static const _keyRegistered = 'user_registered';
  static const _keyName = 'user_name';
  static const _keyGender = 'user_gender';

  factory UserPrefsService() => _instance;
  UserPrefsService._internal();

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<bool> isRegistered() async {
    final prefs = await _getPrefs();
    return prefs.getBool(_keyRegistered) ?? false;
  }

  Future<void> saveUser({required String name, required String gender}) async {
    final prefs = await _getPrefs();
    await prefs.setBool(_keyRegistered, true);
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyGender, gender);
  }

  Future<String?> getName() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyName);
  }

  Future<String?> getGender() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyGender);
  }
}

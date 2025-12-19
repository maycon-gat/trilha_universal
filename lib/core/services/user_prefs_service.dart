import 'package:shared_preferences/shared_preferences.dart';

class UserPrefsService {
  static const _keyRegistered = 'user_registered';
  static const _keyName = 'user_name';
  static const _keyGender = 'user_gender';
  static const _keyCurrentStep = 'current_step';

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

  Future<void> saveCurrentStep(int value, {bool force = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final currentStep = prefs.getInt(_keyCurrentStep) ?? 0;
    if (force || value > currentStep) {
      await prefs.setInt(_keyCurrentStep, value);
    }
  }

  Future<int> getCurrentStep() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyCurrentStep) ?? 0;
  }

  Future<void> resetStepsFrom(int stepIndex) async {
    await saveCurrentStep(stepIndex, force: true);
  }

  Future<void> saveProgressIfNeeded(int stepIndex) async {
    final currentSavedStep = await getCurrentStep();
    if (stepIndex >= currentSavedStep) {
      await saveCurrentStep(stepIndex + 1);
    }
  }

  Future<void> resetProgress(int stepIndex) async {
    await resetStepsFrom(stepIndex);
  }
}

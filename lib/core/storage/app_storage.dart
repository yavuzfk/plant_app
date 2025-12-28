import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const String _keyOnboardingCompleted = 'onboarding_completed';

  final SharedPreferences _prefs;

  AppStorage(this._prefs);

  bool get hasCompletedOnboarding {
    return _prefs.getBool(_keyOnboardingCompleted) ?? false;
  }

  Future<bool> setOnboardingCompleted(bool value) async {
    return await _prefs.setBool(_keyOnboardingCompleted, value);
  }

  /// Clear all stored data for testing
  Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}

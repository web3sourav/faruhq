import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  const PreferencesService();

  static const _managerNameKey = 'manager_name';

  Future<String?> loadManagerName() {
    return loadString(_managerNameKey);
  }

  Future<void> saveManagerName(String managerName) {
    return saveString(_managerNameKey, managerName);
  }

  Future<String?> loadString(String key) {
    return SharedPreferencesAsync().getString(key);
  }

  Future<void> saveString(String key, String value) {
    return SharedPreferencesAsync().setString(key, value);
  }
}

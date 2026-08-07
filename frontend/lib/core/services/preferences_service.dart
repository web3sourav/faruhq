import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  const PreferencesService();

  static const _managerNameKey = 'manager_name';

  Future<String?> loadManagerName() {
    return SharedPreferencesAsync().getString(_managerNameKey);
  }

  Future<void> saveManagerName(String managerName) {
    return SharedPreferencesAsync().setString(_managerNameKey, managerName);
  }
}

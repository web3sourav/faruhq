import 'package:shared_preferences/shared_preferences.dart';

import 'key_value_store.dart';

class SharedPreferencesKeyValueStore extends KeyValueStore {
  const SharedPreferencesKeyValueStore();

  @override
  Future<String?> readString(String key) {
    return SharedPreferencesAsync().getString(key);
  }

  @override
  Future<void> writeString(String key, String value) {
    return SharedPreferencesAsync().setString(key, value);
  }
}

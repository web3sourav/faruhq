import '../storage/key_value_store.dart';

class PreferencesService {
  const PreferencesService({required this.keyValueStore});

  static const _managerNameKey = 'manager_name';

  final KeyValueStore keyValueStore;

  Future<String?> loadManagerName() {
    return keyValueStore.readString(_managerNameKey);
  }

  Future<void> saveManagerName(String managerName) {
    return keyValueStore.writeString(_managerNameKey, managerName);
  }
}

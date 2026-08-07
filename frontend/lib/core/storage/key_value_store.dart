abstract class KeyValueStore {
  const KeyValueStore();

  Future<String?> readString(String key);

  Future<void> writeString(String key, String value);
}

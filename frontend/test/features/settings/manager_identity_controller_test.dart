import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/core/services/preferences_service.dart';
import 'package:frontend/core/storage/key_value_store.dart';
import 'package:frontend/features/settings/manager_identity_controller.dart';

void main() {
  test('uses Faru as the default Manager Name', () {
    final controller = ManagerIdentityController(
      PreferencesService(keyValueStore: _MemoryKeyValueStore()),
    );
    addTearDown(controller.dispose);

    expect(controller.managerName, 'Faru');
  });

  test('loads a persisted Manager Name', () async {
    final store = _MemoryKeyValueStore({'manager_name': 'Annu'});
    final controller = ManagerIdentityController(
      PreferencesService(keyValueStore: store),
    );
    addTearDown(controller.dispose);

    await controller.loadManagerName();

    expect(controller.managerName, 'Annu');
  });

  test('updates and saves the Manager Name', () async {
    final store = _MemoryKeyValueStore();
    final controller = ManagerIdentityController(
      PreferencesService(keyValueStore: store),
    );
    addTearDown(controller.dispose);

    controller.updateManagerName('Annu');
    await Future<void>.delayed(Duration.zero);

    expect(controller.managerName, 'Annu');
    expect(await store.readString('manager_name'), 'Annu');
  });

  test('a startup load does not overwrite an edit', () async {
    final store = _DelayedReadKeyValueStore();
    final controller = ManagerIdentityController(
      PreferencesService(keyValueStore: store),
    );
    addTearDown(controller.dispose);

    final load = controller.loadManagerName();
    controller.updateManagerName('Annu');
    store.completeRead('Saved Before Startup');
    await load;

    expect(controller.managerName, 'Annu');
  });
}

class _MemoryKeyValueStore extends KeyValueStore {
  _MemoryKeyValueStore([Map<String, String>? values]) : _values = values ?? {};

  final Map<String, String> _values;

  @override
  Future<String?> readString(String key) async => _values[key];

  @override
  Future<void> writeString(String key, String value) async {
    _values[key] = value;
  }
}

class _DelayedReadKeyValueStore extends KeyValueStore {
  final Completer<String?> _readCompleter = Completer<String?>();

  void completeRead(String? value) {
    _readCompleter.complete(value);
  }

  @override
  Future<String?> readString(String key) => _readCompleter.future;

  @override
  Future<void> writeString(String key, String value) async {}
}

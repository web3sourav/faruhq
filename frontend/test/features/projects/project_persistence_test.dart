import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/core/storage/key_value_store.dart';
import 'package:frontend/features/projects/data/local_project_repository.dart';
import 'package:frontend/features/projects/data/project_json_mapper.dart';
import 'package:frontend/features/projects/domain/project.dart';

void main() {
  final project = Project(
    id: 'project-1',
    name: 'Launch FaruHQ',
    description: 'Prepare the first release.',
    status: ProjectStatus.active,
    createdAt: _createdAt,
  );

  test('Project serializes and deserializes all fields', () {
    final json = ProjectJsonMapper.toJson(project);
    final restoredProject = ProjectJsonMapper.fromJson(json);

    expect(json, {
      'id': 'project-1',
      'name': 'Launch FaruHQ',
      'description': 'Prepare the first release.',
      'status': 'active',
      'createdAt': _createdAt.toIso8601String(),
    });

    expect(restoredProject.id, project.id);
    expect(restoredProject.name, project.name);
    expect(restoredProject.description, project.description);
    expect(restoredProject.status, project.status);
    expect(restoredProject.createdAt, project.createdAt);
  });

  test('LocalProjectRepository restores saved projects', () async {
    final keyValueStore = _MemoryKeyValueStore();
    final repository = LocalProjectRepository(keyValueStore: keyValueStore);

    await repository.saveProjects([project]);
    final restoredProjects = await repository.loadProjects();

    expect(restoredProjects, hasLength(1));
    expect(restoredProjects.single.id, project.id);
    expect(restoredProjects.single.name, project.name);
    expect(restoredProjects.single.status, ProjectStatus.active);
  });

  test('LocalProjectRepository restores archived project status', () async {
    final keyValueStore = _MemoryKeyValueStore();
    final repository = LocalProjectRepository(keyValueStore: keyValueStore);
    final archivedProject = Project(
      id: project.id,
      name: project.name,
      description: project.description,
      status: ProjectStatus.archived,
      createdAt: project.createdAt,
    );

    await repository.saveProjects([archivedProject]);
    final restoredProjects = await repository.loadProjects();

    expect(restoredProjects.single.status, ProjectStatus.archived);
  });

  test('LocalProjectRepository persists a restored active status', () async {
    final keyValueStore = _MemoryKeyValueStore();
    final repository = LocalProjectRepository(keyValueStore: keyValueStore);
    final restoredProject = Project(
      id: project.id,
      name: project.name,
      description: project.description,
      status: ProjectStatus.active,
      createdAt: project.createdAt,
    );

    await repository.saveProjects([restoredProject]);
    final projectsAfterRestart = await repository.loadProjects();

    expect(projectsAfterRestart.single.status, ProjectStatus.active);
  });

  test('deleted project stays removed after repository reload', () async {
    final keyValueStore = _MemoryKeyValueStore();
    final repository = LocalProjectRepository(keyValueStore: keyValueStore);
    final retainedProject = Project(
      id: 'retained-project',
      name: 'Retained Project',
      description: '',
      status: ProjectStatus.archived,
      createdAt: _createdAt,
    );

    await repository.saveProjects([project, retainedProject]);
    await repository.saveProjects([retainedProject]);
    final projectsAfterRestart = await LocalProjectRepository(
      keyValueStore: keyValueStore,
    ).loadProjects();

    expect(projectsAfterRestart, hasLength(1));
    expect(projectsAfterRestart.single.id, retainedProject.id);
  });
}

final _createdAt = DateTime.utc(2026, 8, 8, 12);

class _MemoryKeyValueStore extends KeyValueStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> readString(String key) async => _values[key];

  @override
  Future<void> writeString(String key, String value) async {
    _values[key] = value;
  }
}

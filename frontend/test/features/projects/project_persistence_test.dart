import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/core/services/preferences_service.dart';
import 'package:frontend/features/projects/data/local_project_repository.dart';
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
    final restoredProject = Project.fromJson(project.toJson());

    expect(restoredProject.id, project.id);
    expect(restoredProject.name, project.name);
    expect(restoredProject.description, project.description);
    expect(restoredProject.status, project.status);
    expect(restoredProject.createdAt, project.createdAt);
  });

  test('LocalProjectRepository restores saved projects', () async {
    final preferences = _MemoryPreferencesService();
    final repository = LocalProjectRepository(preferencesService: preferences);

    await repository.saveProjects([project]);
    final restoredProjects = await repository.loadProjects();

    expect(restoredProjects, hasLength(1));
    expect(restoredProjects.single.id, project.id);
    expect(restoredProjects.single.name, project.name);
    expect(restoredProjects.single.status, ProjectStatus.active);
  });
}

final _createdAt = DateTime.utc(2026, 8, 8, 12);

class _MemoryPreferencesService extends PreferencesService {
  final Map<String, String> _values = {};

  @override
  Future<String?> loadString(String key) async => _values[key];

  @override
  Future<void> saveString(String key, String value) async {
    _values[key] = value;
  }
}

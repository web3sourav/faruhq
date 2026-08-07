import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/features/projects/domain/project.dart';
import 'package:frontend/features/projects/domain/project_repository.dart';
import 'package:frontend/features/projects/projects_controller.dart';

void main() {
  test('archives an active project and persists the collection', () async {
    final repository = _MemoryProjectRepository([_activeProject]);
    final controller = ProjectsController(repository);
    addTearDown(controller.dispose);
    await controller.loadProjects();

    await controller.archiveProject(_activeProject.id);

    expect(controller.projects.single.status, ProjectStatus.archived);
    expect(repository.savedProjects.single.status, ProjectStatus.archived);
    expect(repository.savedProjects.single.name, _activeProject.name);
  });
}

final _activeProject = Project(
  id: 'active-project',
  name: 'Active Project',
  description: 'In progress.',
  status: ProjectStatus.active,
  createdAt: DateTime.utc(2026, 8, 8),
);

class _MemoryProjectRepository extends ProjectRepository {
  _MemoryProjectRepository(List<Project> projects) : _projects = projects;

  final List<Project> _projects;
  List<Project> savedProjects = [];

  @override
  Future<List<Project>> loadProjects() async => List.of(_projects);

  @override
  Future<void> saveProjects(List<Project> projects) async {
    savedProjects = List.of(projects);
  }
}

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

  test('restores an archived project and persists the collection', () async {
    final archivedProject = Project(
      id: _activeProject.id,
      name: _activeProject.name,
      description: _activeProject.description,
      status: ProjectStatus.archived,
      createdAt: _activeProject.createdAt,
    );
    final repository = _MemoryProjectRepository([archivedProject]);
    final controller = ProjectsController(repository);
    addTearDown(controller.dispose);
    await controller.loadProjects();

    await controller.restoreProject(archivedProject.id);

    final restoredProject = controller.projects.single;
    expect(restoredProject.status, ProjectStatus.active);
    expect(restoredProject.id, archivedProject.id);
    expect(restoredProject.name, archivedProject.name);
    expect(restoredProject.description, archivedProject.description);
    expect(restoredProject.createdAt, archivedProject.createdAt);
    expect(repository.savedProjects.single.status, ProjectStatus.active);
  });

  test('permanently deletes an archived project and persists', () async {
    final archivedProject = _projectWithStatus(
      'archived-project',
      ProjectStatus.archived,
    );
    final retainedProject = _projectWithStatus(
      'retained-project',
      ProjectStatus.archived,
    );
    final repository = _MemoryProjectRepository([
      archivedProject,
      retainedProject,
    ]);
    final controller = ProjectsController(repository);
    addTearDown(controller.dispose);
    await controller.loadProjects();

    await controller.deleteProjectPermanently(archivedProject.id);

    expect(controller.projects, [retainedProject]);
    expect(repository.savedProjects, [retainedProject]);
  });

  test('does not permanently delete an active project', () async {
    final repository = _MemoryProjectRepository([_activeProject]);
    final controller = ProjectsController(repository);
    addTearDown(controller.dispose);
    await controller.loadProjects();

    await controller.deleteProjectPermanently(_activeProject.id);

    expect(controller.projects, [_activeProject]);
    expect(repository.saveCallCount, 0);
  });
}

Project _projectWithStatus(String id, ProjectStatus status) => Project(
  id: id,
  name: id,
  description: 'Description',
  status: status,
  createdAt: DateTime.utc(2026, 8, 8),
);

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
  int saveCallCount = 0;

  @override
  Future<List<Project>> loadProjects() async => List.of(_projects);

  @override
  Future<void> saveProjects(List<Project> projects) async {
    saveCallCount++;
    savedProjects = List.of(projects);
  }
}

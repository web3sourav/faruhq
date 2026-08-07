import 'package:flutter/foundation.dart';

import 'domain/project.dart';
import 'domain/project_repository.dart';

class ProjectsController extends ChangeNotifier {
  ProjectsController(this._repository);

  final ProjectRepository _repository;
  final List<Project> _projects = [];

  bool _isLoading = true;

  List<Project> get projects => List.unmodifiable(_projects);
  bool get isLoading => _isLoading;

  Future<void> loadProjects() async {
    final projects = await _repository.loadProjects();
    _projects
      ..clear()
      ..addAll(projects);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> createProject({
    required String name,
    required String description,
  }) async {
    final createdAt = DateTime.now();
    _projects.add(
      Project(
        id: createdAt.microsecondsSinceEpoch.toString(),
        name: name,
        description: description,
        status: ProjectStatus.active,
        createdAt: createdAt,
      ),
    );
    await _repository.saveProjects(_projects);
    notifyListeners();
  }

  Future<void> archiveProject(String projectId) async {
    await _changeProjectStatus(
      projectId,
      from: ProjectStatus.active,
      to: ProjectStatus.archived,
    );
  }

  Future<void> restoreProject(String projectId) async {
    await _changeProjectStatus(
      projectId,
      from: ProjectStatus.archived,
      to: ProjectStatus.active,
    );
  }

  Future<void> deleteProjectPermanently(String projectId) async {
    final projectIndex = _projects.indexWhere(
      (project) => project.id == projectId,
    );
    if (projectIndex == -1 ||
        _projects[projectIndex].status != ProjectStatus.archived) {
      return;
    }

    _projects.removeAt(projectIndex);
    await _repository.saveProjects(_projects);
    notifyListeners();
  }

  Future<void> _changeProjectStatus(
    String projectId, {
    required ProjectStatus from,
    required ProjectStatus to,
  }) async {
    final projectIndex = _projects.indexWhere(
      (project) => project.id == projectId,
    );
    if (projectIndex == -1) {
      return;
    }

    final project = _projects[projectIndex];
    if (project.status != from) {
      return;
    }

    _projects[projectIndex] = Project(
      id: project.id,
      name: project.name,
      description: project.description,
      status: to,
      createdAt: project.createdAt,
    );
    await _repository.saveProjects(_projects);
    notifyListeners();
  }
}

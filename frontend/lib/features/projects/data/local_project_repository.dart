import 'dart:convert';

import '../../../core/services/preferences_service.dart';
import '../domain/project.dart';
import 'project_repository.dart';

class LocalProjectRepository extends ProjectRepository {
  const LocalProjectRepository({
    this.preferencesService = const PreferencesService(),
  });

  static const _projectsKey = 'projects';

  final PreferencesService preferencesService;

  @override
  Future<List<Project>> loadProjects() async {
    final storedProjects = await preferencesService.loadString(_projectsKey);
    if (storedProjects == null) {
      return [];
    }

    final decodedProjects = jsonDecode(storedProjects) as List<dynamic>;
    return decodedProjects
        .map((json) => Project.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveProjects(List<Project> projects) {
    final encodedProjects = jsonEncode(
      projects.map((project) => project.toJson()).toList(),
    );
    return preferencesService.saveString(_projectsKey, encodedProjects);
  }
}

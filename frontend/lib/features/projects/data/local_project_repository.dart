import 'dart:convert';

import '../../../core/storage/key_value_store.dart';
import '../domain/project.dart';
import '../domain/project_repository.dart';
import 'project_json_mapper.dart';

class LocalProjectRepository extends ProjectRepository {
  const LocalProjectRepository({required this.keyValueStore});

  static const _projectsKey = 'projects';

  final KeyValueStore keyValueStore;

  @override
  Future<List<Project>> loadProjects() async {
    final storedProjects = await keyValueStore.readString(_projectsKey);
    if (storedProjects == null) {
      return [];
    }

    final decodedProjects = jsonDecode(storedProjects) as List<dynamic>;
    return decodedProjects
        .map((json) => ProjectJsonMapper.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveProjects(List<Project> projects) {
    final encodedProjects = jsonEncode(
      projects.map(ProjectJsonMapper.toJson).toList(),
    );
    return keyValueStore.writeString(_projectsKey, encodedProjects);
  }
}

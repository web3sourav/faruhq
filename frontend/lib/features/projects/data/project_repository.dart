import '../domain/project.dart';

abstract class ProjectRepository {
  const ProjectRepository();

  Future<List<Project>> loadProjects();

  Future<void> saveProjects(List<Project> projects);
}

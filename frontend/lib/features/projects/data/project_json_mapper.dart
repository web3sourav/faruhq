import '../domain/project.dart';

class ProjectJsonMapper {
  const ProjectJsonMapper._();

  static Project fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      status: ProjectStatus.values.byName(json['status'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  static Map<String, dynamic> toJson(Project project) {
    return {
      'id': project.id,
      'name': project.name,
      'description': project.description,
      'status': project.status.name,
      'createdAt': project.createdAt.toIso8601String(),
    };
  }
}

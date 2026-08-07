enum ProjectStatus { active, completed, archived }

class Project {
  const Project({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String description;
  final ProjectStatus status;
  final DateTime createdAt;
}

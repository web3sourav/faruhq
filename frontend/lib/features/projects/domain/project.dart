enum ProjectStatus { active, completed }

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

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      status: ProjectStatus.values.byName(json['status'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

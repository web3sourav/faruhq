import 'package:flutter/material.dart';

import 'domain/project.dart';
import 'project_delete_confirmation_dialog.dart';

typedef CreateProjectCallback =
    Future<void> Function({required String name, required String description});
typedef ArchiveProjectCallback = Future<void> Function(String projectId);
typedef RestoreProjectCallback = Future<void> Function(String projectId);
typedef DeleteProjectCallback = Future<void> Function(String projectId);

enum _ProjectFilter { active, archived }

class ProjectsDashboard extends StatefulWidget {
  const ProjectsDashboard({
    required this.projects,
    required this.isLoading,
    required this.onCreateProject,
    required this.onArchiveProject,
    required this.onRestoreProject,
    required this.onDeleteProject,
    super.key,
  });

  final List<Project> projects;
  final bool isLoading;
  final CreateProjectCallback onCreateProject;
  final ArchiveProjectCallback onArchiveProject;
  final RestoreProjectCallback onRestoreProject;
  final DeleteProjectCallback onDeleteProject;

  @override
  State<ProjectsDashboard> createState() => _ProjectsDashboardState();
}

class _ProjectsDashboardState extends State<ProjectsDashboard> {
  _ProjectFilter _filter = _ProjectFilter.active;

  Future<void> _createProject(BuildContext context) async {
    final project = await showDialog<_ProjectDraft>(
      context: context,
      builder: (context) => const _CreateProjectDialog(),
    );

    if (project == null) {
      return;
    }

    await widget.onCreateProject(
      name: project.name,
      description: project.description,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleProjects = widget.projects.where((project) {
      return switch (_filter) {
        _ProjectFilter.active => project.status == ProjectStatus.active,
        _ProjectFilter.archived => project.status == ProjectStatus.archived,
      };
    }).toList();

    return ColoredBox(
      color: const Color(0xFF111111),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Projects',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Organize and track active work.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            _ProjectSummary(projects: widget.projects),
            const SizedBox(height: 24),
            if (widget.isLoading)
              const Center(child: CircularProgressIndicator())
            else if (widget.projects.isEmpty)
              _EmptyProjects(onCreateProject: () => _createProject(context))
            else ...[
              SegmentedButton<_ProjectFilter>(
                segments: const [
                  ButtonSegment(
                    value: _ProjectFilter.active,
                    label: Text('Active'),
                  ),
                  ButtonSegment(
                    value: _ProjectFilter.archived,
                    label: Text('Archived'),
                  ),
                ],
                selected: {_filter},
                onSelectionChanged: (selection) {
                  setState(() {
                    _filter = selection.single;
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _filter == _ProjectFilter.active
                        ? 'Active Projects'
                        : 'Archived Projects',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (_filter == _ProjectFilter.active)
                    ElevatedButton.icon(
                      onPressed: () => _createProject(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Create Project'),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              if (visibleProjects.isEmpty)
                _FilteredEmptyState(filter: _filter)
              else
                ...visibleProjects.map(
                  (project) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ProjectCard(
                      project: project,
                      onArchive: project.status == ProjectStatus.active
                          ? () => widget.onArchiveProject(project.id)
                          : null,
                      onRestore: project.status == ProjectStatus.archived
                          ? () => widget.onRestoreProject(project.id)
                          : null,
                      onDelete: project.status == ProjectStatus.archived
                          ? () async {
                              final confirmed =
                                  await showProjectDeleteConfirmation(
                                    context,
                                    project,
                                  );
                              if (confirmed) {
                                await widget.onDeleteProject(project.id);
                              }
                            }
                          : null,
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProjectSummary extends StatelessWidget {
  const _ProjectSummary({required this.projects});

  final List<Project> projects;

  @override
  Widget build(BuildContext context) {
    final activeProjects = projects
        .where((project) => project.status == ProjectStatus.active)
        .length;
    final completedProjects = projects
        .where((project) => project.status == ProjectStatus.completed)
        .length;

    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            label: 'Total Projects',
            value: projects.length,
            valueKey: const Key('projects-total-count'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            label: 'Active',
            value: activeProjects,
            valueKey: const Key('projects-active-count'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            label: 'Completed',
            value: completedProjects,
            valueKey: const Key('projects-completed-count'),
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.valueKey,
  });

  final String label;
  final int value;
  final Key valueKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border.all(color: const Color(0xFF2A2A2A)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(
            '$value',
            key: valueKey,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _FilteredEmptyState extends StatelessWidget {
  const _FilteredEmptyState({required this.filter});

  final _ProjectFilter filter;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        filter == _ProjectFilter.active
            ? 'No active projects'
            : 'No archived projects',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}

class _EmptyProjects extends StatelessWidget {
  const _EmptyProjects({required this.onCreateProject});

  final VoidCallback onCreateProject;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        border: Border.all(color: const Color(0xFF2A2A2A)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.folder_open_outlined,
            size: 42,
            color: Colors.white54,
          ),
          const SizedBox(height: 12),
          const Text(
            'No projects yet',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          const Text(
            'Create your first project to start organizing tasks, agents, and progress.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: onCreateProject,
            child: const Text('Create Project'),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.project,
    required this.onArchive,
    required this.onRestore,
    required this.onDelete,
  });

  final Project project;
  final VoidCallback? onArchive;
  final VoidCallback? onRestore;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final actionButtonStyle = TextButton.styleFrom(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(vertical: 8),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border.all(color: const Color(0xFF2A2A2A)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.folder_outlined, color: Colors.greenAccent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (project.description.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    project.description,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(
            width: 112,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  switch (project.status) {
                    ProjectStatus.active => 'Active',
                    ProjectStatus.completed => 'Completed',
                    ProjectStatus.archived => 'Archived',
                  },
                  style: TextStyle(
                    color: project.status == ProjectStatus.active
                        ? Colors.greenAccent
                        : Colors.white54,
                  ),
                ),
                const SizedBox(height: 8),
                if (onArchive != null)
                  TextButton.icon(
                    style: actionButtonStyle,
                    onPressed: onArchive,
                    icon: const Icon(Icons.archive_outlined),
                    label: const Text('Archive'),
                  ),
                if (onRestore != null)
                  TextButton.icon(
                    style: actionButtonStyle,
                    onPressed: onRestore,
                    icon: const Icon(Icons.restore),
                    label: const Text('Restore'),
                  ),
                if (onRestore != null && onDelete != null)
                  const SizedBox(height: 4),
                if (onDelete != null)
                  TextButton.icon(
                    style: actionButtonStyle,
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CreateProjectDialog extends StatefulWidget {
  const _CreateProjectDialog();

  @override
  State<_CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<_CreateProjectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.of(context).pop(
      _ProjectDraft(
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Project'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Project Name'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a project name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _submit, child: const Text('Create')),
      ],
    );
  }
}

class _ProjectDraft {
  const _ProjectDraft({required this.name, required this.description});

  final String name;
  final String description;
}

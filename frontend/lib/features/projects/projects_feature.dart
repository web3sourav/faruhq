import 'dart:async';

import 'package:flutter/material.dart';

import 'domain/project_repository.dart';
import 'projects_controller.dart';
import 'projects_dashboard.dart';

class ProjectsFeature extends StatefulWidget {
  const ProjectsFeature({required this.repository, super.key});

  final ProjectRepository repository;

  @override
  State<ProjectsFeature> createState() => _ProjectsFeatureState();
}

class _ProjectsFeatureState extends State<ProjectsFeature> {
  late final ProjectsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ProjectsController(widget.repository);
    unawaited(_controller.loadProjects());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, child) {
        return ProjectsDashboard(
          projects: _controller.projects,
          isLoading: _controller.isLoading,
          onCreateProject: _controller.createProject,
          onArchiveProject: _controller.archiveProject,
          onRestoreProject: _controller.restoreProject,
          onDeleteProject: _controller.deleteProjectPermanently,
        );
      },
    );
  }
}

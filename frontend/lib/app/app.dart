import 'package:flutter/material.dart';

import '../core/services/preferences_service.dart';
import '../features/projects/data/local_project_repository.dart';
import '../features/projects/data/project_repository.dart';
import '../features/shell/shell_screen.dart';

class FaruHQApp extends StatelessWidget {
  const FaruHQApp({
    this.preferencesService = const PreferencesService(),
    this.projectRepository = const LocalProjectRepository(),
    super.key,
  });

  final PreferencesService preferencesService;
  final ProjectRepository projectRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaruHQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: ShellScreen(
        preferencesService: preferencesService,
        projectRepository: projectRepository,
      ),
    );
  }
}

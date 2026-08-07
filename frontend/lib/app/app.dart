import 'dart:async';

import 'package:flutter/material.dart';

import '../core/services/preferences_service.dart';
import '../core/storage/shared_preferences_key_value_store.dart';
import '../features/projects/data/local_project_repository.dart';
import '../features/projects/domain/project_repository.dart';
import '../features/settings/manager_identity_controller.dart';
import '../features/shell/shell_screen.dart';

class FaruHQApp extends StatefulWidget {
  const FaruHQApp({
    this.preferencesService = const PreferencesService(
      keyValueStore: SharedPreferencesKeyValueStore(),
    ),
    this.projectRepository = const LocalProjectRepository(
      keyValueStore: SharedPreferencesKeyValueStore(),
    ),
    super.key,
  });

  final PreferencesService preferencesService;
  final ProjectRepository projectRepository;

  @override
  State<FaruHQApp> createState() => _FaruHQAppState();
}

class _FaruHQAppState extends State<FaruHQApp> {
  late final ManagerIdentityController _managerIdentityController;

  @override
  void initState() {
    super.initState();
    _managerIdentityController = ManagerIdentityController(
      widget.preferencesService,
    );
    unawaited(_managerIdentityController.loadManagerName());
  }

  @override
  void dispose() {
    _managerIdentityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _managerIdentityController,
      builder: (context, child) {
        return MaterialApp(
          title: 'FaruHQ',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark(),
          home: ShellScreen(
            managerName: _managerIdentityController.managerName,
            onManagerNameChanged: _managerIdentityController.updateManagerName,
            projectRepository: widget.projectRepository,
          ),
        );
      },
    );
  }
}

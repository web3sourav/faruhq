import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/services/preferences_service.dart';
import '../home/home_dashboard.dart';
import '../projects/data/local_project_repository.dart';
import '../projects/data/project_repository.dart';
import '../projects/projects_feature.dart';
import '../settings/settings_dashboard.dart';
import '../workspace/workspace_dashboard.dart';
import 'bottom_console.dart';
import 'sidebar.dart';
import 'top_bar.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({
    this.preferencesService = const PreferencesService(),
    this.projectRepository = const LocalProjectRepository(),
    super.key,
  });

  final PreferencesService preferencesService;
  final ProjectRepository projectRepository;

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  SidebarItem _selectedItem = SidebarItem.home;
  String _managerName = 'Faru';
  bool _managerNameWasEdited = false;

  @override
  void initState() {
    super.initState();
    _loadManagerName();
  }

  Future<void> _loadManagerName() async {
    final savedManagerName = await widget.preferencesService.loadManagerName();
    if (!mounted || _managerNameWasEdited || savedManagerName == null) {
      return;
    }

    setState(() {
      _managerName = savedManagerName;
    });
  }

  bool get _showsBottomConsole =>
      _selectedItem == SidebarItem.home ||
      _selectedItem == SidebarItem.workspace;

  void _selectItem(SidebarItem item) {
    setState(() {
      _selectedItem = item;
    });
  }

  void _updateManagerName(String name) {
    setState(() {
      _managerName = name;
      _managerNameWasEdited = true;
    });
    unawaited(widget.preferencesService.saveManagerName(name));
  }

  Widget _buildContent() {
    return IndexedStack(
      index: _selectedItem.index,
      children: [
        HomeDashboard(
          managerName: _managerName,
          onOpenWorkspace: () => _selectItem(SidebarItem.workspace),
          onViewProjects: () => _selectItem(SidebarItem.projects),
        ),
        WorkspaceDashboard(managerName: _managerName),
        ProjectsFeature(repository: widget.projectRepository),
        SettingsDashboard(
          managerName: _managerName,
          onManagerNameChanged: _updateManagerName,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: Row(
        children: [
          Sidebar(selectedItem: _selectedItem, onItemSelected: _selectItem),
          Expanded(
            child: Column(
              children: [
                const TopBar(),
                Expanded(child: _buildContent()),
                if (_showsBottomConsole)
                  BottomConsole(managerName: _managerName),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

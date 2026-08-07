import 'package:flutter/material.dart';

import '../home/home_dashboard.dart';
import '../projects/domain/project_repository.dart';
import '../projects/projects_feature.dart';
import '../settings/settings_dashboard.dart';
import '../workspace/workspace_dashboard.dart';
import 'bottom_console.dart';
import 'sidebar.dart';
import 'top_bar.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({
    required this.managerName,
    required this.onManagerNameChanged,
    required this.projectRepository,
    super.key,
  });

  final String managerName;
  final ValueChanged<String> onManagerNameChanged;
  final ProjectRepository projectRepository;

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  SidebarItem _selectedItem = SidebarItem.home;

  bool get _showsBottomConsole =>
      _selectedItem == SidebarItem.home ||
      _selectedItem == SidebarItem.workspace;

  void _selectItem(SidebarItem item) {
    setState(() {
      _selectedItem = item;
    });
  }

  Widget _buildContent() {
    return IndexedStack(
      index: _selectedItem.index,
      children: [
        HomeDashboard(
          managerName: widget.managerName,
          onOpenWorkspace: () => _selectItem(SidebarItem.workspace),
          onViewProjects: () => _selectItem(SidebarItem.projects),
        ),
        WorkspaceDashboard(managerName: widget.managerName),
        ProjectsFeature(repository: widget.projectRepository),
        SettingsDashboard(
          managerName: widget.managerName,
          onManagerNameChanged: widget.onManagerNameChanged,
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
                  BottomConsole(managerName: widget.managerName),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

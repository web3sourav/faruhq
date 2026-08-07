import 'package:flutter/material.dart';

import '../home/home_dashboard.dart';
import '../projects/projects_dashboard.dart';
import '../settings/settings_dashboard.dart';
import '../workspace/workspace_dashboard.dart';
import 'bottom_console.dart';
import 'sidebar.dart';
import 'top_bar.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  SidebarItem _selectedItem = SidebarItem.home;
  String _managerName = 'Faru';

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
    });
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
        const ProjectsDashboard(),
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
          Sidebar(
            selectedItem: _selectedItem,
            onItemSelected: _selectItem,
          ),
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

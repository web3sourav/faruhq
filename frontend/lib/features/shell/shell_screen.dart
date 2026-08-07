import 'package:flutter/material.dart';

import 'bottom_console.dart';
import 'sidebar.dart';
import 'top_bar.dart';
import 'workspace.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  SidebarItem _selectedItem = SidebarItem.home;

  bool get _showsBottomConsole =>
      _selectedItem == SidebarItem.home ||
      _selectedItem == SidebarItem.workspace;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: Row(
        children: [
          Sidebar(
            selectedItem: _selectedItem,
            onItemSelected: (item) {
              setState(() {
                _selectedItem = item;
              });
            },
          ),
          Expanded(
            child: Column(
              children: [
                const TopBar(),
                Expanded(child: Workspace(title: _selectedItem.label)),
                if (_showsBottomConsole) const BottomConsole(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

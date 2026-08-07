import 'package:flutter/material.dart';

import 'bottom_console.dart';
import 'sidebar.dart';
import 'top_bar.dart';
import 'workspace.dart';

class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: Column(
              children: [
                const TopBar(),
                const Expanded(child: Workspace()),
                const BottomConsole(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

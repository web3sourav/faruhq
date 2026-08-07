import 'package:flutter/material.dart';

enum SidebarItem {
  home('Home', Icons.home_outlined),
  workspace('Workspace', Icons.workspaces_outline),
  projects('Projects', Icons.folder_outlined),
  settings('Settings', Icons.settings_outlined);

  const SidebarItem(this.label, this.icon);

  final String label;
  final IconData icon;
}

class Sidebar extends StatelessWidget {
  const Sidebar({
    required this.selectedItem,
    required this.onItemSelected,
    super.key,
  });

  final SidebarItem selectedItem;
  final ValueChanged<SidebarItem> onItemSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      color: const Color(0xFF1A1A1A),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: SidebarItem.values.map((item) {
            final isSelected = item == selectedItem;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Material(
                color: isSelected
                    ? const Color(0xFF2A2A2A)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: () => onItemSelected(item),
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 88,
                    height: 60,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          color: isSelected
                              ? Colors.greenAccent
                              : Colors.white70,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.greenAccent
                                : Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

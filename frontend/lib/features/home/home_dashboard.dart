import 'package:flutter/material.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({
    required this.managerName,
    required this.onOpenWorkspace,
    required this.onViewProjects,
    super.key,
  });

  final String managerName;
  final VoidCallback onOpenWorkspace;
  final VoidCallback onViewProjects;

  void _showNewTaskMessage(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Task creation is coming soon.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF111111),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back.',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'FaruHQ is running locally.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _StatusCard(label: 'Manager', value: managerName),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: _StatusCard(label: 'Active Agents', value: '0'),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: _StatusCard(label: 'Running Tasks', value: '0'),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: _StatusCard(label: 'System', value: 'Local'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Recent Activity',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            const _ActivityList(),
            const SizedBox(height: 24),
            const Text(
              'Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _showNewTaskMessage(context),
                  icon: const Icon(Icons.add_task),
                  label: const Text('New Task'),
                ),
                OutlinedButton.icon(
                  onPressed: onOpenWorkspace,
                  icon: const Icon(Icons.workspaces_outline),
                  label: const Text('Open Workspace'),
                ),
                OutlinedButton.icon(
                  onPressed: onViewProjects,
                  icon: const Icon(Icons.folder_outlined),
                  label: const Text('View Projects'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.label, required this.value});

  final String label;
  final String value;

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
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ActivityList extends StatelessWidget {
  const _ActivityList();

  static const _items = [
    'FaruHQ started',
    'Local workspace ready',
    'Waiting for your first task',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: _items
            .map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 8,
                      color: Colors.greenAccent,
                    ),
                    const SizedBox(width: 10),
                    Text(item, style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

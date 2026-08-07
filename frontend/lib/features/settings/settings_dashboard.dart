import 'package:flutter/material.dart';

class SettingsDashboard extends StatefulWidget {
  const SettingsDashboard({
    required this.managerName,
    required this.onManagerNameChanged,
    super.key,
  });

  final String managerName;
  final ValueChanged<String> onManagerNameChanged;

  @override
  State<SettingsDashboard> createState() => _SettingsDashboardState();
}

class _SettingsDashboardState extends State<SettingsDashboard> {
  late final TextEditingController _managerNameController;

  bool _voiceEnabled = true;
  bool _checkInsEnabled = true;
  String _theme = 'Dark';
  bool _animationsEnabled = true;
  String _aiMode = 'Local';
  bool _memoryEnabled = true;
  bool _remoteAccessEnabled = false;

  @override
  void initState() {
    super.initState();
    _managerNameController = TextEditingController(text: widget.managerName);
  }

  @override
  void didUpdateWidget(SettingsDashboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_managerNameController.text != widget.managerName) {
      _managerNameController.text = widget.managerName;
    }
  }

  @override
  void dispose() {
    _managerNameController.dispose();
    super.dispose();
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
              'Settings',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Customize how FaruHQ behaves.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            _SettingsSection(
              title: 'Manager',
              children: [
                TextField(
                  controller: _managerNameController,
                  onChanged: widget.onManagerNameChanged,
                  decoration: const InputDecoration(
                    labelText: 'Manager Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Current manager: ${widget.managerName.isEmpty ? 'Unnamed' : widget.managerName}',
                  style: const TextStyle(color: Colors.white54),
                ),
                const SizedBox(height: 8),
                _ToggleSetting(
                  title: 'Voice',
                  value: _voiceEnabled,
                  onChanged: (value) {
                    setState(() {
                      _voiceEnabled = value;
                    });
                  },
                ),
                _ToggleSetting(
                  title: 'Personal Check-ins',
                  value: _checkInsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _checkInsEnabled = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: 'Appearance',
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _theme,
                  decoration: const InputDecoration(
                    labelText: 'Theme',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Dark', child: Text('Dark')),
                    DropdownMenuItem(value: 'System', child: Text('System')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _theme = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 8),
                _ToggleSetting(
                  title: 'Animation',
                  value: _animationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _animationsEnabled = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: 'AI',
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _aiMode,
                  decoration: const InputDecoration(
                    labelText: 'Mode',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Local', child: Text('Local')),
                    DropdownMenuItem(value: 'Cloud', child: Text('Cloud')),
                    DropdownMenuItem(value: 'Hybrid', child: Text('Hybrid')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _aiMode = value;
                      });
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: 'Privacy',
              children: [
                _ToggleSetting(
                  title: 'Memory',
                  value: _memoryEnabled,
                  onChanged: (value) {
                    setState(() {
                      _memoryEnabled = value;
                    });
                  },
                ),
                _ToggleSetting(
                  title: 'Remote Access',
                  value: _remoteAccessEnabled,
                  onChanged: (value) {
                    setState(() {
                      _remoteAccessEnabled = value;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFF2A2A2A)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ToggleSetting extends StatelessWidget {
  const _ToggleSetting({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      subtitle: Text(
        value ? 'Enabled' : 'Disabled',
        style: const TextStyle(color: Colors.white54),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}

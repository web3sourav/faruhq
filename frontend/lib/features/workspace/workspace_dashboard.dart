import 'package:flutter/material.dart';

class WorkspaceDashboard extends StatelessWidget {
  const WorkspaceDashboard({required this.managerName, super.key});

  final String managerName;

  static const _agentNames = [
    'Research Agent',
    'Developer Agent',
    'Marketing Agent',
    'Sales Agent',
  ];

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
              'Workspace',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Your active AI office will appear here.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            _OfficePanel(managerName: managerName),
            const SizedBox(height: 24),
            const Text(
              'Agent Slots',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            const Text(
              'Four planned roles for Worker Rooms 3–6.',
              style: TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final columnCount = constraints.maxWidth >= 720 ? 4 : 2;

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columnCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 140,
                  ),
                  itemCount: _agentNames.length,
                  itemBuilder: (context, index) {
                    return _AgentSlot(name: _agentNames[index]);
                  },
                );
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Reserved Worker Rooms',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            const Text(
              'Two empty rooms are reserved for future Worker Agents.',
              style: TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(child: _ReservedRoom(roomNumber: 7)),
                SizedBox(width: 12),
                Expanded(child: _ReservedRoom(roomNumber: 8)),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Office Overview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _OfficeOverview(managerName: managerName),
          ],
        ),
      ),
    );
  }
}

class _OfficePanel extends StatelessWidget {
  const _OfficePanel({required this.managerName});

  final String managerName;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        border: Border.all(color: const Color(0xFF333333)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.apartment, size: 38, color: Colors.greenAccent),
          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 8,
            children: [
              const _OfficeDetail(label: 'CEO Office', value: 'Occupied'),
              _OfficeDetail(label: 'Manager Office', value: managerName),
              const _OfficeDetail(label: 'Status', value: 'Idle'),
            ],
          ),
        ],
      ),
    );
  }
}

class _OfficeDetail extends StatelessWidget {
  const _OfficeDetail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: '$label: ',
        style: const TextStyle(color: Colors.white70),
        children: [
          TextSpan(
            text: value,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _AgentSlot extends StatelessWidget {
  const _AgentSlot({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border.all(color: const Color(0xFF2A2A2A)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          const Text(
            'Status: Not Created',
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const Spacer(),
          const SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: null,
              child: Text('Create Agent'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReservedRoom extends StatelessWidget {
  const _ReservedRoom({required this.roomNumber});

  final int roomNumber;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        border: Border.all(color: const Color(0xFF2A2A2A)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.meeting_room_outlined, color: Colors.white38),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Worker Room $roomNumber'),
              const SizedBox(height: 3),
              const Text(
                'Reserved • Empty',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OfficeOverview extends StatelessWidget {
  const _OfficeOverview({required this.managerName});

  final String managerName;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Wrap(
        spacing: 32,
        runSpacing: 8,
        children: [
          const _OfficeDetail(label: 'Total Rooms', value: '8'),
          const _OfficeDetail(label: 'CEO Office', value: 'Occupied'),
          _OfficeDetail(label: 'Manager Office', value: managerName),
          const _OfficeDetail(label: 'Active Worker Agents', value: '0 / 6'),
          const _OfficeDetail(label: 'Available Worker Rooms', value: '6'),
        ],
      ),
    );
  }
}

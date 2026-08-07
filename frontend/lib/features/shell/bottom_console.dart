import 'package:flutter/material.dart';

class BottomConsole extends StatefulWidget {
  const BottomConsole({required this.managerName, super.key});

  final String managerName;

  @override
  State<BottomConsole> createState() => _BottomConsoleState();
}

class _BottomConsoleState extends State<BottomConsole> {
  final TextEditingController _controller = TextEditingController();
  String? _latestMessage;

  void _submitMessage() {
    final message = _controller.text.trim();
    if (message.isEmpty) {
      return;
    }

    setState(() {
      _latestMessage = message;
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ColoredBox(
        color: const Color(0xFF202020),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${widget.managerName}: Ready.',
                      style: const TextStyle(color: Colors.greenAccent),
                    ),
                    if (_latestMessage != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        'You: $_latestMessage',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _controller,
                  onSubmitted: (_) => _submitMessage(),
                  decoration: InputDecoration(
                    hintText: 'Message ${widget.managerName}',
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _submitMessage,
                child: const Text('Send'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

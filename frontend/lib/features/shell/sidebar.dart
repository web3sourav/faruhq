import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      color: const Color(0xFF1A1A1A),
      child: const Center(
        child: Icon(
          Icons.dashboard,
          color: Colors.greenAccent,
          size: 32,
        ),
      ),
    );
  }
}
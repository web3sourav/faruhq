import 'package:flutter/material.dart';

import '../features/shell/shell_screen.dart';

class FaruHQApp extends StatelessWidget {
  const FaruHQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaruHQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ShellScreen(),
    );
  }
}
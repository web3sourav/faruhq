import 'package:flutter/material.dart';

import '../core/services/preferences_service.dart';
import '../features/shell/shell_screen.dart';

class FaruHQApp extends StatelessWidget {
  const FaruHQApp({
    this.preferencesService = const PreferencesService(),
    super.key,
  });

  final PreferencesService preferencesService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaruHQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: ShellScreen(preferencesService: preferencesService),
    );
  }
}

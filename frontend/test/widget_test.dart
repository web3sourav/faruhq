import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/app/app.dart';
import 'package:frontend/core/services/preferences_service.dart';

void main() {
  testWidgets('FaruHQ application renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      FaruHQApp(preferencesService: _FakePreferencesService()),
    );
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    expect(app.title, 'FaruHQ');
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('loads persisted manager name', (WidgetTester tester) async {
    final preferencesService = _FakePreferencesService(managerName: 'Annu');

    await tester.pumpWidget(
      FaruHQApp(preferencesService: preferencesService),
    );
    await tester.pumpAndSettle();

    expect(find.text('Annu'), findsOneWidget);
    expect(find.text('Annu: Ready.'), findsOneWidget);
  });

  testWidgets('persists manager name changes', (WidgetTester tester) async {
    final preferencesService = _FakePreferencesService();

    await tester.pumpWidget(
      FaruHQApp(preferencesService: preferencesService),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Annu');
    await tester.pumpAndSettle();

    expect(preferencesService.managerName, 'Annu');
  });
}

class _FakePreferencesService extends PreferencesService {
  _FakePreferencesService({this.managerName});

  String? managerName;

  @override
  Future<String?> loadManagerName() async => managerName;

  @override
  Future<void> saveManagerName(String managerName) async {
    this.managerName = managerName;
  }
}

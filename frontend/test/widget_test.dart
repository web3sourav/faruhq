import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/app/app.dart';
import 'package:frontend/core/services/preferences_service.dart';
import 'package:frontend/core/storage/key_value_store.dart';
import 'package:frontend/features/projects/domain/project.dart';
import 'package:frontend/features/projects/domain/project_repository.dart';

void main() {
  testWidgets('FaruHQ application renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      FaruHQApp(
        preferencesService: _FakePreferencesService(),
        projectRepository: _FakeProjectRepository(),
      ),
    );
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    expect(app.title, 'FaruHQ');
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('loads persisted manager name', (WidgetTester tester) async {
    final preferencesService = _FakePreferencesService(managerName: 'Annu');

    await tester.pumpWidget(
      FaruHQApp(
        preferencesService: preferencesService,
        projectRepository: _FakeProjectRepository(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Annu'), findsOneWidget);
    expect(find.text('Annu: Ready.'), findsOneWidget);
  });

  testWidgets('persists manager name changes', (WidgetTester tester) async {
    final preferencesService = _FakePreferencesService();

    await tester.pumpWidget(
      FaruHQApp(
        preferencesService: preferencesService,
        projectRepository: _FakeProjectRepository(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Annu');
    await tester.pumpAndSettle();

    expect(preferencesService.managerName, 'Annu');
  });

  testWidgets('restored projects remain active after an application restart', (
    WidgetTester tester,
  ) async {
    final projectRepository = _FakeProjectRepository();

    await tester.pumpWidget(
      FaruHQApp(
        preferencesService: _FakePreferencesService(),
        projectRepository: projectRepository,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Projects'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create Project'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Launch FaruHQ');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Prepare the first release.',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Create'));
    await tester.pumpAndSettle();

    expect(find.text('Launch FaruHQ'), findsOneWidget);
    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();
    expect(find.text('Launch FaruHQ'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      FaruHQApp(
        preferencesService: _FakePreferencesService(),
        projectRepository: projectRepository,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Projects'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archived'));
    await tester.pumpAndSettle();

    expect(find.text('Launch FaruHQ'), findsOneWidget);
    await tester.tap(find.text('Restore'));
    await tester.pumpAndSettle();
    expect(find.text('Launch FaruHQ'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      FaruHQApp(
        preferencesService: _FakePreferencesService(),
        projectRepository: projectRepository,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Projects'));
    await tester.pumpAndSettle();

    expect(find.text('Launch FaruHQ'), findsOneWidget);
  });
}

class _FakePreferencesService extends PreferencesService {
  _FakePreferencesService({this.managerName})
    : super(keyValueStore: _NoopKeyValueStore());

  String? managerName;

  @override
  Future<String?> loadManagerName() async => managerName;

  @override
  Future<void> saveManagerName(String managerName) async {
    this.managerName = managerName;
  }
}

class _NoopKeyValueStore extends KeyValueStore {
  @override
  Future<String?> readString(String key) async => null;

  @override
  Future<void> writeString(String key, String value) async {}
}

class _FakeProjectRepository extends ProjectRepository {
  final List<Project> _projects = [];

  @override
  Future<List<Project>> loadProjects() async => List.of(_projects);

  @override
  Future<void> saveProjects(List<Project> projects) async {
    _projects
      ..clear()
      ..addAll(projects);
  }
}

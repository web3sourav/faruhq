import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/features/projects/domain/project.dart';
import 'package:frontend/features/projects/domain/project_repository.dart';
import 'package:frontend/features/projects/projects_dashboard.dart';
import 'package:frontend/features/projects/projects_feature.dart';

void main() {
  testWidgets('filters active and archived projects and keeps counters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProjectsDashboard(
          projects: [_activeProject, _archivedProject, _completedProject],
          isLoading: false,
          onCreateProject: ({required name, required description}) async {},
          onArchiveProject: (projectId) async {},
          onRestoreProject: (projectId) async {},
          onDeleteProject: (projectId) async {},
        ),
      ),
    );

    expect(find.text('Active Project'), findsOneWidget);
    expect(find.text('Archived Project'), findsNothing);
    expect(find.text('Completed Project'), findsNothing);
    expect(_summaryValue(tester, 'projects-total-count'), '3');
    expect(_summaryValue(tester, 'projects-active-count'), '1');
    expect(_summaryValue(tester, 'projects-completed-count'), '1');

    await tester.tap(find.text('Archived'));
    await tester.pump();

    expect(find.text('Active Project'), findsNothing);
    expect(find.text('Archived Project'), findsOneWidget);
    expect(find.text('Archived'), findsWidgets);
  });

  testWidgets('active project Archive action triggers its callback', (
    WidgetTester tester,
  ) async {
    String? archivedProjectId;
    await tester.pumpWidget(
      MaterialApp(
        home: ProjectsDashboard(
          projects: [_activeProject],
          isLoading: false,
          onCreateProject: ({required name, required description}) async {},
          onArchiveProject: (projectId) async {
            archivedProjectId = projectId;
          },
          onRestoreProject: (projectId) async {},
          onDeleteProject: (projectId) async {},
        ),
      ),
    );

    await tester.ensureVisible(find.text('Archive'));
    await tester.pump();
    await tester.tap(find.text('Archive'));
    await tester.pump();

    expect(archivedProjectId, _activeProject.id);
  });

  testWidgets('archived project Restore action triggers its callback', (
    WidgetTester tester,
  ) async {
    String? restoredProjectId;
    await tester.pumpWidget(
      MaterialApp(
        home: ProjectsDashboard(
          projects: [_archivedProject],
          isLoading: false,
          onCreateProject: ({required name, required description}) async {},
          onArchiveProject: (projectId) async {},
          onRestoreProject: (projectId) async {
            restoredProjectId = projectId;
          },
          onDeleteProject: (projectId) async {},
        ),
      ),
    );

    await tester.tap(find.text('Archived'));
    await tester.pump();
    await tester.ensureVisible(find.text('Restore'));
    await tester.pump();
    await tester.tap(find.text('Restore'));
    await tester.pump();

    expect(restoredProjectId, _archivedProject.id);
  });

  testWidgets('restoring updates filters and summary counters', (
    WidgetTester tester,
  ) async {
    final repository = _MemoryProjectRepository([_archivedProject]);
    await tester.pumpWidget(
      MaterialApp(home: ProjectsFeature(repository: repository)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archived'));
    await tester.pump();
    await tester.ensureVisible(find.text('Restore'));
    await tester.pump();

    await tester.tap(find.text('Restore'));
    await tester.pumpAndSettle();

    expect(find.text('Archived Project'), findsNothing);
    expect(_summaryValue(tester, 'projects-active-count'), '1');
    await tester.tap(find.text('Active').last);
    await tester.pump();
    expect(find.text('Archived Project'), findsOneWidget);
    expect(repository.savedProjects.single.status, ProjectStatus.active);
  });

  testWidgets('active project has no Delete action', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProjectsDashboard(
          projects: [_activeProject],
          isLoading: false,
          onCreateProject: ({required name, required description}) async {},
          onArchiveProject: (projectId) async {},
          onRestoreProject: (projectId) async {},
          onDeleteProject: (projectId) async {},
        ),
      ),
    );

    expect(find.text('Delete'), findsNothing);
  });

  testWidgets('Delete confirmation Cancel makes no change', (
    WidgetTester tester,
  ) async {
    String? deletedProjectId;
    await _pumpArchivedDashboard(
      tester,
      onDeleteProject: (projectId) async {
        deletedProjectId = projectId;
      },
    );

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete project permanently?'), findsOneWidget);
    expect(find.text(_archivedProject.name), findsNWidgets(2));
    expect(find.text('This action cannot be undone.'), findsOneWidget);
    expect(
      find.text('Once deleted, this project cannot be restored.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(deletedProjectId, isNull);
  });

  testWidgets('confirmation Delete triggers callback for selected project', (
    WidgetTester tester,
  ) async {
    String? deletedProjectId;
    await _pumpArchivedDashboard(
      tester,
      onDeleteProject: (projectId) async {
        deletedProjectId = projectId;
      },
    );

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete').last);
    await tester.pumpAndSettle();

    expect(deletedProjectId, _archivedProject.id);
  });

  testWidgets('confirmed deletion updates counters and archived view', (
    WidgetTester tester,
  ) async {
    final repository = _MemoryProjectRepository([_archivedProject]);
    await tester.pumpWidget(
      MaterialApp(home: ProjectsFeature(repository: repository)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archived'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Delete'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete').last);
    await tester.pumpAndSettle();

    expect(find.text('Archived Project'), findsNothing);
    expect(find.text('No projects yet'), findsOneWidget);
    expect(_summaryValue(tester, 'projects-total-count'), '0');
    expect(repository.savedProjects, isEmpty);
  });
}

Future<void> _pumpArchivedDashboard(
  WidgetTester tester, {
  required DeleteProjectCallback onDeleteProject,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: ProjectsDashboard(
        projects: [_archivedProject],
        isLoading: false,
        onCreateProject: ({required name, required description}) async {},
        onArchiveProject: (projectId) async {},
        onRestoreProject: (projectId) async {},
        onDeleteProject: onDeleteProject,
      ),
    ),
  );
  await tester.tap(find.text('Archived'));
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text('Delete'));
  await tester.pumpAndSettle();
}

String? _summaryValue(WidgetTester tester, String key) {
  return tester.widget<Text>(find.byKey(ValueKey(key))).data;
}

final _activeProject = Project(
  id: 'active-project',
  name: 'Active Project',
  description: '',
  status: ProjectStatus.active,
  createdAt: DateTime.utc(2026, 8, 8),
);

final _archivedProject = Project(
  id: 'archived-project',
  name: 'Archived Project',
  description: '',
  status: ProjectStatus.archived,
  createdAt: DateTime.utc(2026, 8, 7),
);

final _completedProject = Project(
  id: 'completed-project',
  name: 'Completed Project',
  description: '',
  status: ProjectStatus.completed,
  createdAt: DateTime.utc(2026, 8, 6),
);

class _MemoryProjectRepository extends ProjectRepository {
  _MemoryProjectRepository(List<Project> projects) : _projects = projects;

  final List<Project> _projects;
  List<Project> savedProjects = [];

  @override
  Future<List<Project>> loadProjects() async => List.of(_projects);

  @override
  Future<void> saveProjects(List<Project> projects) async {
    savedProjects = List.of(projects);
  }
}

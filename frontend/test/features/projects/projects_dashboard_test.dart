import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/features/projects/domain/project.dart';
import 'package:frontend/features/projects/projects_dashboard.dart';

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
        ),
      ),
    );

    await tester.ensureVisible(find.text('Archive'));
    await tester.pump();
    await tester.tap(find.text('Archive'));
    await tester.pump();

    expect(archivedProjectId, _activeProject.id);
  });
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

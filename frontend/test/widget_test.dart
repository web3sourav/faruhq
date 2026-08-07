import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/app/app.dart';

void main() {
  testWidgets('FaruHQ application renders', (WidgetTester tester) async {
    await tester.pumpWidget(const FaruHQApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    expect(app.title, 'FaruHQ');
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

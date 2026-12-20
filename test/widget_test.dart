import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab04_tasks/main.dart';

void main() {
  testWidgets('starts with two tasks and student id in AppBar', (tester) async {
    await tester.pumpWidget(const TaskApp());
    expect(find.text('Tasks · 67114587'), findsOneWidget);
    expect(find.text('อ่านสไลด์ Lab T4'), findsOneWidget);
    expect(find.text('วาดแผนผัง navigation'), findsOneWidget);
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('adding a task shows new row on Home', (tester) async {
    await tester.pumpWidget(const TaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Add Task · 67114587'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('titleField')), 'Submit Lab L4');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Tasks · 67114587'), findsOneWidget);
    expect(find.text('Submit Lab L4'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(3));
  });

  testWidgets('saving with empty title shows error', (tester) async {
    await tester.pumpWidget(const TaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('กรุณาใส่ชื่อ task'), findsOneWidget);
    expect(find.text('Add Task · 67114587'), findsOneWidget);
  });

  testWidgets('back from Add leaves list unchanged', (tester) async {
    await tester.pumpWidget(const TaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Tasks · 67114587'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(2));
  });

  testWidgets('mark as done from Detail shows Done chip', (tester) async {
    await tester.pumpWidget(const TaskApp());
    await tester.tap(find.text('อ่านสไลด์ Lab T4'));
    await tester.pumpAndSettle();
    expect(find.text('Detail · 67114587'), findsOneWidget);
    await tester.tap(find.text('Mark as done'));
    await tester.pumpAndSettle();
    expect(find.text('Tasks · 67114587'), findsOneWidget);
    expect(find.widgetWithText(Chip, 'Done'), findsOneWidget);
  });

  testWidgets('back from Detail leaves task not done', (tester) async {
    await tester.pumpWidget(const TaskApp());
    await tester.tap(find.text('อ่านสไลด์ Lab T4'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(Chip), findsNothing);
  });

  testWidgets('Mark as done is disabled for a done task', (tester) async {
    await tester.pumpWidget(const TaskApp());
    await tester.tap(find.text('อ่านสไลด์ Lab T4'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark as done'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('อ่านสไลด์ Lab T4'));
    await tester.pumpAndSettle();
    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text('Mark as done'),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ),
    );
    expect(button.onPressed, isNull);
    expect(find.text('สถานะ: Done'), findsOneWidget);
  });
}

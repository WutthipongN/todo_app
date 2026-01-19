import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/presentation/widgets/empty_todo_widget.dart';

void main() {
  group('EmptyTodoWidget', () {
    Widget createWidget({VoidCallback? onAddPressed}) {
      return MaterialApp(
        home: Scaffold(
          body: EmptyTodoWidget(onAddPressed: onAddPressed),
        ),
      );
    }

    testWidgets('displays "No Tasks Yet" title', (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.text('No Tasks Yet'), findsOneWidget);
    });

    testWidgets('displays subtitle text', (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.text('Add your first task to get started'), findsOneWidget);
    });

    testWidgets('displays checklist icon', (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.byIcon(Icons.checklist_outlined), findsOneWidget);
    });

    testWidgets('displays Add Task button when onAddPressed is provided',
        (tester) async {
      await tester.pumpWidget(createWidget(onAddPressed: () {}));

      expect(find.text('Add Task'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('does not display Add Task button when onAddPressed is null',
        (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.text('Add Task'), findsNothing);
    });

    testWidgets('calls onAddPressed when button is tapped', (tester) async {
      bool pressed = false;
      await tester.pumpWidget(createWidget(onAddPressed: () => pressed = true));

      await tester.tap(find.text('Add Task'));
      await tester.pump();

      expect(pressed, isTrue);
    });
  });
}

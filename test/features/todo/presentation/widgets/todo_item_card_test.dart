import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_item_card.dart';

void main() {
  group('TodoItemCard', () {
    late TodoEntity testTodo;

    setUp(() {
      testTodo = TodoEntity(
        id: 'test-1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: false,
        priority: TodoPriority.medium,
        createdAt: DateTime.now(),
      );
    });

    Widget createWidget({
      required TodoEntity todo,
      VoidCallback? onTap,
      VoidCallback? onToggle,
      VoidCallback? onDelete,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: TodoItemCard(
              todo: todo,
              onTap: onTap,
              onToggle: onToggle,
              onDelete: onDelete,
            ),
          ),
        ),
      );
    }

    testWidgets('displays todo title', (tester) async {
      await tester.pumpWidget(createWidget(todo: testTodo));

      expect(find.text('Test Task'), findsOneWidget);
    });

    testWidgets('displays todo description', (tester) async {
      await tester.pumpWidget(createWidget(todo: testTodo));

      expect(find.text('Test Description'), findsOneWidget);
    });

    testWidgets('does not display description when empty', (tester) async {
      final todoWithoutDesc = TodoEntity(
        id: 'test-2',
        title: 'Test Task No Desc',
        description: null,
        isCompleted: false,
        priority: TodoPriority.medium,
        createdAt: DateTime.now(),
      );
      await tester.pumpWidget(createWidget(todo: todoWithoutDesc));

      expect(find.text('Test Task No Desc'), findsOneWidget);
      // Description text should not exist when null
      expect(
        find.byWidgetPredicate(
          (widget) => widget is Text && widget.data == todoWithoutDesc.description,
        ),
        findsNothing,
      );
    });

    testWidgets('shows check icon when completed', (tester) async {
      final completedTodo = testTodo.copyWith(isCompleted: true);
      await tester.pumpWidget(createWidget(todo: completedTodo));

      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    testWidgets('does not show check icon when not completed', (tester) async {
      await tester.pumpWidget(createWidget(todo: testTodo));

      expect(find.byIcon(Icons.check), findsNothing);
    });

    testWidgets('calls onTap when card is tapped', (tester) async {
      bool tapped = false;
      await tester.pumpWidget(createWidget(
        todo: testTodo,
        onTap: () => tapped = true,
      ));

      await tester.tap(find.byType(InkWell));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('calls onToggle when checkbox is tapped', (tester) async {
      bool toggled = false;
      await tester.pumpWidget(createWidget(
        todo: testTodo,
        onToggle: () => toggled = true,
      ));

      // Find the GestureDetector that wraps the checkbox
      final checkboxFinder = find.descendant(
        of: find.byType(TodoItemCard),
        matching: find.byWidgetPredicate(
          (widget) => widget is GestureDetector && widget.child is Container,
        ),
      );

      await tester.tap(checkboxFinder.first);
      await tester.pump();

      expect(toggled, isTrue);
    });

    testWidgets('displays due date when set', (tester) async {
      final todoWithDueDate = testTodo.copyWith(
        dueDate: DateTime.now().add(const Duration(days: 1)),
      );
      await tester.pumpWidget(createWidget(todo: todoWithDueDate));

      expect(find.text('Tomorrow'), findsOneWidget);
    });

    testWidgets('renders high priority todo', (tester) async {
      final highPriorityTodo = testTodo.copyWith(priority: TodoPriority.high);
      await tester.pumpWidget(createWidget(todo: highPriorityTodo));

      expect(find.text('Test Task'), findsOneWidget);
    });
  });
}

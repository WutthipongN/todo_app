import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';

void main() {
  group('TodoEntity', () {
    final testDate = DateTime(2026, 1, 19, 10, 0);

    test('creates entity with required fields', () {
      final todo = TodoEntity(
        id: '1',
        title: 'Test Todo',
        createdAt: testDate,
      );

      expect(todo.id, '1');
      expect(todo.title, 'Test Todo');
      expect(todo.description, isNull);
      expect(todo.isCompleted, false);
      expect(todo.priority, TodoPriority.medium);
      expect(todo.createdAt, testDate);
      expect(todo.dueDate, isNull);
    });

    test('creates entity with all fields', () {
      final dueDate = DateTime(2026, 1, 20);
      final todo = TodoEntity(
        id: '1',
        title: 'Test Todo',
        description: 'Description',
        isCompleted: true,
        priority: TodoPriority.high,
        createdAt: testDate,
        dueDate: dueDate,
      );

      expect(todo.description, 'Description');
      expect(todo.isCompleted, true);
      expect(todo.priority, TodoPriority.high);
      expect(todo.dueDate, dueDate);
    });

    group('copyWith', () {
      late TodoEntity original;

      setUp(() {
        original = TodoEntity(
          id: '1',
          title: 'Original',
          description: 'Original desc',
          isCompleted: false,
          priority: TodoPriority.low,
          createdAt: testDate,
        );
      });

      test('copies with new title', () {
        final copied = original.copyWith(title: 'New Title');

        expect(copied.title, 'New Title');
        expect(copied.id, original.id);
        expect(copied.description, original.description);
      });

      test('copies with new isCompleted', () {
        final copied = original.copyWith(isCompleted: true);

        expect(copied.isCompleted, true);
        expect(copied.title, original.title);
      });

      test('copies with new priority', () {
        final copied = original.copyWith(priority: TodoPriority.high);

        expect(copied.priority, TodoPriority.high);
      });

      test('returns same values when no changes', () {
        final copied = original.copyWith();

        expect(copied.id, original.id);
        expect(copied.title, original.title);
        expect(copied.description, original.description);
        expect(copied.isCompleted, original.isCompleted);
        expect(copied.priority, original.priority);
      });
    });

    group('equality', () {
      test('two entities with same props are equal', () {
        final todo1 = TodoEntity(
          id: '1',
          title: 'Test',
          createdAt: testDate,
        );
        final todo2 = TodoEntity(
          id: '1',
          title: 'Test',
          createdAt: testDate,
        );

        expect(todo1, equals(todo2));
      });

      test('two entities with different ids are not equal', () {
        final todo1 = TodoEntity(
          id: '1',
          title: 'Test',
          createdAt: testDate,
        );
        final todo2 = TodoEntity(
          id: '2',
          title: 'Test',
          createdAt: testDate,
        );

        expect(todo1, isNot(equals(todo2)));
      });
    });

    group('TodoPriority', () {
      test('has three values', () {
        expect(TodoPriority.values.length, 3);
      });

      test('contains low, medium, high', () {
        expect(TodoPriority.values, contains(TodoPriority.low));
        expect(TodoPriority.values, contains(TodoPriority.medium));
        expect(TodoPriority.values, contains(TodoPriority.high));
      });
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_state.dart';

void main() {
  group('TodoState', () {
    final today = DateTime(2026, 1, 19);
    final yesterday = DateTime(2026, 1, 18);
    final tomorrow = DateTime(2026, 1, 20);

    List<TodoEntity> createTestTodos() {
      return [
        TodoEntity(
          id: '1',
          title: 'Todo 1',
          isCompleted: false,
          createdAt: today,
          dueDate: today,
        ),
        TodoEntity(
          id: '2',
          title: 'Todo 2',
          isCompleted: true,
          createdAt: today,
          dueDate: today,
        ),
        TodoEntity(
          id: '3',
          title: 'Todo 3',
          isCompleted: false,
          createdAt: yesterday,
          dueDate: yesterday,
        ),
        TodoEntity(
          id: '4',
          title: 'Future Todo',
          isCompleted: false,
          createdAt: today,
          dueDate: tomorrow,
        ),
      ];
    }

    group('TodoInitial', () {
      test('two instances are equal', () {
        const state1 = TodoInitial();
        const state2 = TodoInitial();
        expect(state1, equals(state2));
      });
    });

    group('TodoLoading', () {
      test('two instances are equal', () {
        const state1 = TodoLoading();
        const state2 = TodoLoading();
        expect(state1, equals(state2));
      });
    });

    group('TodoError', () {
      test('contains error message', () {
        const state = TodoError(message: 'Error occurred');
        expect(state.message, 'Error occurred');
      });

      test('two states with same message are equal', () {
        const state1 = TodoError(message: 'Error');
        const state2 = TodoError(message: 'Error');
        expect(state1, equals(state2));
      });
    });

    group('TodoLoaded', () {
      group('fromTodos factory', () {
        test('filters todos by selected date (dueDate)', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          // Should include todos with dueDate = today
          expect(state.todos.length, 2);
          expect(state.todos.any((t) => t.id == '1'), isTrue);
          expect(state.todos.any((t) => t.id == '2'), isTrue);
        });

        test('separates completed and pending todos', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.completedTodos.length, 1);
          expect(state.pendingTodos.length, 1);
          expect(state.completedTodos.first.id, '2');
          expect(state.pendingTodos.first.id, '1');
        });

        test('uses today as default selected date', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos);

          expect(state.selectedDate.year, DateTime.now().year);
          expect(state.selectedDate.month, DateTime.now().month);
          expect(state.selectedDate.day, DateTime.now().day);
        });

        test('stores all todos in allTodos', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.allTodos.length, 4);
        });
      });

      group('counts', () {
        test('totalCount returns filtered todos count', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.totalCount, 2);
        });

        test('completedCount returns completed todos count', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.completedCount, 1);
        });

        test('pendingCount returns pending todos count', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.pendingCount, 1);
        });
      });

      group('availableDates', () {
        test('returns unique dates from todos', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.availableDates.length, 3); // today, yesterday, tomorrow
        });

        test('sorts dates in descending order', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.availableDates.first, tomorrow);
          expect(state.availableDates.last, yesterday);
        });

        test('includes future due dates', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state.availableDates, contains(tomorrow));
        });
      });

      group('copyWithDate', () {
        test('creates new state with different selected date', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);
          final newState = state.copyWithDate(yesterday);

          expect(newState.selectedDate, yesterday);
          expect(newState.todos.length, 1); // Only yesterday's todo
          expect(newState.todos.first.id, '3');
        });

        test('preserves allTodos', () {
          final todos = createTestTodos();
          final state = TodoLoadedExtension.fromTodos(todos, selectedDate: today);
          final newState = state.copyWithDate(yesterday);

          expect(newState.allTodos.length, 4);
        });
      });

      group('equality', () {
        test('two states with same data are equal', () {
          final todos = createTestTodos();
          final state1 = TodoLoadedExtension.fromTodos(todos, selectedDate: today);
          final state2 = TodoLoadedExtension.fromTodos(todos, selectedDate: today);

          expect(state1, equals(state2));
        });

        test('two states with different dates are not equal', () {
          final todos = createTestTodos();
          final state1 = TodoLoadedExtension.fromTodos(todos, selectedDate: today);
          final state2 = TodoLoadedExtension.fromTodos(todos, selectedDate: yesterday);

          expect(state1, isNot(equals(state2)));
        });
      });
    });
  });
}

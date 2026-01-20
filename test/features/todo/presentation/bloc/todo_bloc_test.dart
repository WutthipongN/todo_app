import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/core/error/failures.dart';
import 'package:todo_app/core/usecases/usecase.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';
import 'package:todo_app/features/todo/domain/usecases/add_todo.dart';
import 'package:todo_app/features/todo/domain/usecases/delete_todo.dart';
import 'package:todo_app/features/todo/domain/usecases/get_todos.dart';
import 'package:todo_app/features/todo/domain/usecases/toggle_todo_status.dart';
import 'package:todo_app/features/todo/domain/usecases/update_todo.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_state.dart';

class MockGetTodos extends Mock implements GetTodos {}

class MockAddTodo extends Mock implements AddTodo {}

class MockUpdateTodo extends Mock implements UpdateTodo {}

class MockDeleteTodo extends Mock implements DeleteTodo {}

class MockToggleTodoStatus extends Mock implements ToggleTodoStatus {}

void main() {
  late TodoBloc bloc;
  late MockGetTodos mockGetTodos;
  late MockAddTodo mockAddTodo;
  late MockUpdateTodo mockUpdateTodo;
  late MockDeleteTodo mockDeleteTodo;
  late MockToggleTodoStatus mockToggleTodoStatus;

  setUp(() {
    mockGetTodos = MockGetTodos();
    mockAddTodo = MockAddTodo();
    mockUpdateTodo = MockUpdateTodo();
    mockDeleteTodo = MockDeleteTodo();
    mockToggleTodoStatus = MockToggleTodoStatus();

    bloc = TodoBloc(
      getTodos: mockGetTodos,
      addTodo: mockAddTodo,
      updateTodo: mockUpdateTodo,
      deleteTodo: mockDeleteTodo,
      toggleTodoStatus: mockToggleTodoStatus,
    );
  });

  setUpAll(() {
    registerFallbackValue(NoParams());
    registerFallbackValue(AddTodoParams(
      todo: TodoEntity(id: '', title: '', createdAt: DateTime.now()),
    ));
    registerFallbackValue(DeleteTodoParams(id: ''));
    registerFallbackValue(ToggleTodoStatusParams(id: ''));
  });

  tearDown(() {
    bloc.close();
  });

  final testTodos = [
    TodoEntity(
      id: '1',
      title: 'Test Todo 1',
      createdAt: DateTime.now(),
      dueDate: DateTime.now(),
    ),
    TodoEntity(
      id: '2',
      title: 'Test Todo 2',
      isCompleted: true,
      createdAt: DateTime.now(),
      dueDate: DateTime.now(),
    ),
  ];

  group('TodoBloc', () {
    test('initial state is TodoInitial', () {
      expect(bloc.state, const TodoInitial());
    });

    group('TodoLoadRequested', () {
      blocTest<TodoBloc, TodoState>(
        'emits [TodoLoading, TodoLoaded] when successful',
        build: () {
          when(() => mockGetTodos(any()))
              .thenAnswer((_) async => Right(testTodos));
          return bloc;
        },
        act: (bloc) => bloc.add(const TodoLoadRequested()),
        expect: () => [
          const TodoLoading(),
          isA<TodoLoaded>(),
        ],
        verify: (_) {
          verify(() => mockGetTodos(any())).called(1);
        },
      );

      blocTest<TodoBloc, TodoState>(
        'emits [TodoLoading, TodoError] when fails',
        build: () {
          when(() => mockGetTodos(any())).thenAnswer(
            (_) async => const Left(CacheFailure('Error')),
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const TodoLoadRequested()),
        expect: () => [
          const TodoLoading(),
          const TodoError(message: 'Error'),
        ],
      );
    });

    group('TodoDateChanged', () {
      // Use tomorrow's date to ensure a state change occurs
      final newDate = DateTime.now().add(const Duration(days: 1));

      blocTest<TodoBloc, TodoState>(
        'emits TodoLoaded with new selected date',
        build: () {
          when(() => mockGetTodos(any()))
              .thenAnswer((_) async => Right(testTodos));
          return bloc;
        },
        seed: () => TodoLoadedExtension.fromTodos(testTodos),
        act: (bloc) => bloc.add(TodoDateChanged(date: newDate)),
        expect: () => [
          isA<TodoLoaded>().having(
            (state) => state.selectedDate,
            'selectedDate',
            DateTime(newDate.year, newDate.month, newDate.day),
          ),
        ],
      );

      blocTest<TodoBloc, TodoState>(
        'does nothing when state is not TodoLoaded',
        build: () => bloc,
        act: (bloc) => bloc.add(TodoDateChanged(date: newDate)),
        expect: () => [],
      );
    });

    group('TodoDeleted', () {
      blocTest<TodoBloc, TodoState>(
        'emits TodoLoaded without deleted todo when successful',
        build: () {
          when(() => mockDeleteTodo(any()))
              .thenAnswer((_) async => const Right(null));
          return bloc;
        },
        seed: () => TodoLoadedExtension.fromTodos(testTodos),
        act: (bloc) => bloc.add(const TodoDeleted(id: '1')),
        expect: () => [
          isA<TodoLoaded>().having(
            (state) => state.allTodos.length,
            'allTodos.length',
            1,
          ),
        ],
        verify: (_) {
          verify(() => mockDeleteTodo(const DeleteTodoParams(id: '1')))
              .called(1);
        },
      );

      blocTest<TodoBloc, TodoState>(
        'emits TodoError when delete fails',
        build: () {
          when(() => mockDeleteTodo(any())).thenAnswer(
            (_) async => const Left(CacheFailure('Delete failed')),
          );
          return bloc;
        },
        seed: () => TodoLoadedExtension.fromTodos(testTodos),
        act: (bloc) => bloc.add(const TodoDeleted(id: '1')),
        expect: () => [
          const TodoError(message: 'Delete failed'),
        ],
      );
    });

    group('TodoStatusToggled', () {
      blocTest<TodoBloc, TodoState>(
        'toggles todo completion status',
        build: () {
          when(() => mockToggleTodoStatus(any()))
              .thenAnswer((_) async => const Right(null));
          return bloc;
        },
        seed: () => TodoLoadedExtension.fromTodos(testTodos),
        act: (bloc) => bloc.add(const TodoStatusToggled(id: '1')),
        expect: () => [
          isA<TodoLoaded>().having(
            (state) => state.allTodos.firstWhere((t) => t.id == '1').isCompleted,
            'isCompleted',
            true, // Was false, now true
          ),
        ],
      );
    });
  });
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/usecases/usecase.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';
import 'package:todo_app/features/todo/domain/usecases/add_todo.dart';
import 'package:todo_app/features/todo/domain/usecases/delete_todo.dart';
import 'package:todo_app/features/todo/domain/usecases/get_todos.dart';
import 'package:todo_app/features/todo/domain/usecases/toggle_todo_status.dart';
import 'package:todo_app/features/todo/domain/usecases/update_todo.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_state.dart';
import 'package:uuid/uuid.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final UpdateTodo updateTodo;
  final DeleteTodo deleteTodo;
  final ToggleTodoStatus toggleTodoStatus;

  TodoBloc({
    required this.getTodos,
    required this.addTodo,
    required this.updateTodo,
    required this.deleteTodo,
    required this.toggleTodoStatus,
  }) : super(const TodoInitial()) {
    on<TodoLoadRequested>(_onLoadRequested);
    on<TodoAdded>(_onAdded);
    on<TodoUpdated>(_onUpdated);
    on<TodoDeleted>(_onDeleted);
    on<TodoStatusToggled>(_onStatusToggled);
    on<TodoDateChanged>(_onDateChanged);
  }

  Future<void> _onLoadRequested(
    TodoLoadRequested event,
    Emitter<TodoState> emit,
  ) async {
    emit(const TodoLoading());

    final result = await getTodos(NoParams());

    result.fold(
      (failure) => emit(TodoError(message: failure.message)),
      (todos) => emit(TodoLoadedExtension.fromTodos(todos)),
    );
  }

  void _onDateChanged(
    TodoDateChanged event,
    Emitter<TodoState> emit,
  ) {
    final currentState = state;
    if (currentState is! TodoLoaded) return;

    emit(TodoLoadedExtension.fromTodos(currentState.allTodos, selectedDate: event.date));
  }

  Future<void> _onAdded(
    TodoAdded event,
    Emitter<TodoState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TodoLoaded) return;

    final newTodo = TodoEntity(
      id: const Uuid().v4(),
      title: event.title,
      description: event.description,
      priority: event.priority,
      createdAt: DateTime.now(),
      dueDate: event.dueDate,
    );

    final result = await addTodo(AddTodoParams(todo: newTodo));

    result.fold(
      (failure) => emit(TodoError(message: failure.message)),
      (todo) {
        final updatedTodos = [todo, ...currentState.allTodos];
        emit(TodoLoadedExtension.fromTodos(updatedTodos, selectedDate: currentState.selectedDate));
      },
    );
  }

  Future<void> _onUpdated(
    TodoUpdated event,
    Emitter<TodoState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TodoLoaded) return;

    final result = await updateTodo(UpdateTodoParams(todo: event.todo));

    result.fold(
      (failure) => emit(TodoError(message: failure.message)),
      (todo) {
        final updatedTodos = currentState.allTodos.map((t) {
          return t.id == todo.id ? todo : t;
        }).toList();
        emit(TodoLoadedExtension.fromTodos(updatedTodos, selectedDate: currentState.selectedDate));
      },
    );
  }

  Future<void> _onDeleted(
    TodoDeleted event,
    Emitter<TodoState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TodoLoaded) return;

    final result = await deleteTodo(DeleteTodoParams(id: event.id));

    result.fold(
      (failure) => emit(TodoError(message: failure.message)),
      (_) {
        final updatedTodos =
            currentState.allTodos.where((t) => t.id != event.id).toList();
        emit(TodoLoadedExtension.fromTodos(updatedTodos, selectedDate: currentState.selectedDate));
      },
    );
  }

  Future<void> _onStatusToggled(
    TodoStatusToggled event,
    Emitter<TodoState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TodoLoaded) return;

    final result =
        await toggleTodoStatus(ToggleTodoStatusParams(id: event.id));

    result.fold(
      (failure) => emit(TodoError(message: failure.message)),
      (_) {
        final updatedTodos = currentState.allTodos.map((t) {
          if (t.id == event.id) {
            return t.copyWith(isCompleted: !t.isCompleted);
          }
          return t;
        }).toList();
        emit(TodoLoadedExtension.fromTodos(updatedTodos, selectedDate: currentState.selectedDate));
      },
    );
  }
}

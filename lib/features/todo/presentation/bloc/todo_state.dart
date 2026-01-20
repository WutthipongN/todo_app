import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';

part 'todo_state.freezed.dart';

@freezed
sealed class TodoState with _$TodoState {
  const TodoState._();

  const factory TodoState.initial() = TodoInitial;
  const factory TodoState.loading() = TodoLoading;
  const factory TodoState.loaded({
    required List<TodoEntity> allTodos,
    required List<TodoEntity> todos,
    required List<TodoEntity> completedTodos,
    required List<TodoEntity> pendingTodos,
    required DateTime selectedDate,
  }) = TodoLoaded;
  const factory TodoState.error({required String message}) = TodoError;
}

extension TodoLoadedExtension on TodoLoaded {
  static TodoLoaded fromTodos(List<TodoEntity> allTodos, {DateTime? selectedDate}) {
    final date = selectedDate ?? DateTime.now();
    final dateOnly = DateTime(date.year, date.month, date.day);

    // Filter todos by dueDate OR createdAt date
    final filteredTodos = allTodos.where((t) {
      // Check if dueDate matches selected date
      if (t.dueDate != null) {
        final dueDate = DateTime(t.dueDate!.year, t.dueDate!.month, t.dueDate!.day);
        if (dueDate == dateOnly) return true;
      }
      // Also check createdAt for todos without dueDate
      final createdDate = DateTime(t.createdAt.year, t.createdAt.month, t.createdAt.day);
      return createdDate == dateOnly && t.dueDate == null;
    }).toList();

    final completed = filteredTodos.where((t) => t.isCompleted).toList();
    final pending = filteredTodos.where((t) => !t.isCompleted).toList();

    return TodoLoaded(
      allTodos: allTodos,
      todos: filteredTodos,
      completedTodos: completed,
      pendingTodos: pending,
      selectedDate: dateOnly,
    );
  }

  TodoLoaded copyWithDate(DateTime newDate) {
    return TodoLoadedExtension.fromTodos(allTodos, selectedDate: newDate);
  }

  int get totalCount => todos.length;
  int get completedCount => completedTodos.length;
  int get pendingCount => pendingTodos.length;

  // Get dates that have todos (including future due dates)
  List<DateTime> get availableDates {
    final dates = <DateTime>{};
    for (final todo in allTodos) {
      // Add dueDate if available
      if (todo.dueDate != null) {
        dates.add(DateTime(todo.dueDate!.year, todo.dueDate!.month, todo.dueDate!.day));
      } else {
        // Add createdAt for todos without dueDate
        dates.add(DateTime(todo.createdAt.year, todo.createdAt.month, todo.createdAt.day));
      }
    }
    final sortedDates = dates.toList()..sort((a, b) => b.compareTo(a));
    return sortedDates;
  }
}

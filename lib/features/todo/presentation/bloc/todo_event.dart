import 'package:equatable/equatable.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class TodoLoadRequested extends TodoEvent {
  const TodoLoadRequested();
}

class TodoAdded extends TodoEvent {
  final String title;
  final String? description;
  final TodoPriority priority;
  final DateTime? dueDate;

  const TodoAdded({
    required this.title,
    this.description,
    this.priority = TodoPriority.medium,
    this.dueDate,
  });

  @override
  List<Object?> get props => [title, description, priority, dueDate];
}

class TodoUpdated extends TodoEvent {
  final TodoEntity todo;

  const TodoUpdated({required this.todo});

  @override
  List<Object?> get props => [todo];
}

class TodoDeleted extends TodoEvent {
  final String id;

  const TodoDeleted({required this.id});

  @override
  List<Object?> get props => [id];
}

class TodoStatusToggled extends TodoEvent {
  final String id;

  const TodoStatusToggled({required this.id});

  @override
  List<Object?> get props => [id];
}

class TodoDateChanged extends TodoEvent {
  final DateTime date;

  const TodoDateChanged({required this.date});

  @override
  List<Object?> get props => [date];
}

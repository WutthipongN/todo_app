import 'package:equatable/equatable.dart';

enum TodoPriority { low, medium, high }

class TodoEntity extends Equatable {
  final String id;
  final String title;
  final String? description;
  final bool isCompleted;
  final TodoPriority priority;
  final DateTime createdAt;
  final DateTime? dueDate;

  const TodoEntity({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.priority = TodoPriority.medium,
    required this.createdAt,
    this.dueDate,
  });

  TodoEntity copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    TodoPriority? priority,
    DateTime? createdAt,
    DateTime? dueDate,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        isCompleted,
        priority,
        createdAt,
        dueDate,
      ];
}

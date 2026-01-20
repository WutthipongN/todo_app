import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo_entity.freezed.dart';

enum TodoPriority { low, medium, high }

@freezed
class TodoEntity with _$TodoEntity {
  const factory TodoEntity({
    required String id,
    required String title,
    String? description,
    @Default(false) bool isCompleted,
    @Default(TodoPriority.medium) TodoPriority priority,
    required DateTime createdAt,
    DateTime? dueDate,
  }) = _TodoEntity;
}

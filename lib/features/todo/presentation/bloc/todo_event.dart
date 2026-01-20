import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';

part 'todo_event.freezed.dart';

@freezed
sealed class TodoEvent with _$TodoEvent {
  const factory TodoEvent.loadRequested() = TodoLoadRequested;
  const factory TodoEvent.added({
    required String title,
    String? description,
    @Default(TodoPriority.medium) TodoPriority priority,
    DateTime? dueDate,
  }) = TodoAdded;
  const factory TodoEvent.updated({required TodoEntity todo}) = TodoUpdated;
  const factory TodoEvent.deleted({required String id}) = TodoDeleted;
  const factory TodoEvent.statusToggled({required String id}) = TodoStatusToggled;
  const factory TodoEvent.dateChanged({required DateTime date}) = TodoDateChanged;
}

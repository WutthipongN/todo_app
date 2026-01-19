import 'package:flutter/material.dart';
import 'package:todo_app/core/theme/app_theme.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';

class TodoItemCard extends StatelessWidget {
  final TodoEntity todo;
  final VoidCallback? onTap;
  final VoidCallback? onToggle;
  final VoidCallback? onDelete;

  const TodoItemCard({
    super.key,
    required this.todo,
    this.onTap,
    this.onToggle,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(todo.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.delete_outline,
          color: Colors.white,
          size: 28,
        ),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Checkbox
                _buildCheckbox(context),
                const SizedBox(width: 12),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitle(context),
                      if (todo.description?.isNotEmpty ?? false) ...[
                        const SizedBox(height: 4),
                        _buildDescription(context),
                      ],
                      if (todo.dueDate != null) ...[
                        const SizedBox(height: 8),
                        _buildDueDate(context),
                      ],
                    ],
                  ),
                ),
                // Priority indicator
                _buildPriorityIndicator(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: todo.isCompleted
                ? AppTheme.successColor
                : AppTheme.textHint,
            width: 2,
          ),
          color: todo.isCompleted ? AppTheme.successColor : Colors.transparent,
        ),
        child: todo.isCompleted
            ? const Icon(
                Icons.check,
                size: 18,
                color: Colors.white,
              )
            : null,
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      todo.title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            color: todo.isCompleted
                ? AppTheme.textHint
                : AppTheme.textPrimary,
          ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Text(
      todo.description!,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
            decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
          ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDueDate(BuildContext context) {
    final isOverdue = todo.dueDate!.isBefore(DateTime.now()) && !todo.isCompleted;

    return Row(
      children: [
        Icon(
          Icons.calendar_today_outlined,
          size: 14,
          color: isOverdue ? Colors.red : AppTheme.textSecondary,
        ),
        const SizedBox(width: 4),
        Text(
          _formatDate(todo.dueDate!),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isOverdue ? Colors.red : AppTheme.textSecondary,
              ),
        ),
      ],
    );
  }

  Widget _buildPriorityIndicator() {
    Color color;
    switch (todo.priority) {
      case TodoPriority.high:
        color = Colors.red;
        break;
      case TodoPriority.medium:
        color = Colors.orange;
        break;
      case TodoPriority.low:
        color = Colors.green;
        break;
    }

    return Container(
      width: 4,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly == today) {
      return 'Today';
    } else if (dateOnly == tomorrow) {
      return 'Tomorrow';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

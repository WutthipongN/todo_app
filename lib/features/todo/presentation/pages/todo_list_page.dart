import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/theme/app_theme.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:todo_app/features/auth/presentation/pages/login_page.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_app/features/todo/presentation/bloc/todo_state.dart';
import 'package:todo_app/features/todo/presentation/widgets/add_todo_bottom_sheet.dart';
import 'package:todo_app/features/todo/presentation/widgets/date_selector.dart';
import 'package:todo_app/features/todo/presentation/widgets/empty_todo_widget.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_item_card.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_stats_card.dart';
import 'package:todo_app/features/todo/presentation/widgets/edit_todo_bottom_sheet.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  @override
  void initState() {
    super.initState();
    context.read<TodoBloc>().add(const TodoLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const LoginPage()),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        appBar: _buildAppBar(context),
        body: _buildBody(),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddTodoBottomSheet(context),
          icon: const Icon(Icons.add),
          label: const Text('Add Task'),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('My Tasks'),
      actions: [
        BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final user = state is AuthAuthenticated ? state.user : null;
            return PopupMenuButton<String>(
              icon: CircleAvatar(
                radius: 16,
                backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                backgroundImage:
                    user?.photoUrl != null ? NetworkImage(user!.photoUrl!) : null,
                child: user?.photoUrl == null
                    ? const Icon(Icons.person, size: 20)
                    : null,
              ),
              onSelected: (value) {
                if (value == 'logout') {
                  context.read<AuthBloc>().add(const AuthSignOutRequested());
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  enabled: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.displayName ?? 'User',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        user?.email ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Colors.red, size: 20),
                      SizedBox(width: 8),
                      Text('Sign Out', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildBody() {
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        if (state is TodoLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is TodoError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  'Something went wrong',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  state.message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<TodoBloc>().add(const TodoLoadRequested());
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                ),
              ],
            ),
          );
        }

        if (state is TodoLoaded) {
          // Show empty widget only if no todos at all
          if (state.allTodos.isEmpty) {
            return EmptyTodoWidget(
              onAddPressed: () => _showAddTodoBottomSheet(context),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<TodoBloc>().add(const TodoLoadRequested());
            },
            child: CustomScrollView(
              slivers: [
                // Date Selector
                SliverToBoxAdapter(
                  child: DateSelector(
                    selectedDate: state.selectedDate,
                    availableDates: state.availableDates,
                    onDateSelected: (date) {
                      context.read<TodoBloc>().add(TodoDateChanged(date: date));
                    },
                  ),
                ),

                // Stats Card
                SliverToBoxAdapter(
                  child: TodoStatsCard(
                    totalCount: state.totalCount,
                    completedCount: state.completedCount,
                    pendingCount: state.pendingCount,
                  ),
                ),

                // Empty state for selected date
                if (state.todos.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.event_busy_outlined,
                            size: 64,
                            color: AppTheme.textHint,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No tasks for this day',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppTheme.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 8),
                          TextButton.icon(
                            onPressed: () => _showAddTodoBottomSheet(context),
                            icon: const Icon(Icons.add),
                            label: const Text('Add Task'),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Pending Tasks Section
                if (state.pendingTodos.isNotEmpty) ...[
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        'Pending (${state.pendingCount})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final todo = state.pendingTodos[index];
                        return TodoItemCard(
                          todo: todo,
                          onToggle: () => _toggleTodo(context, todo.id),
                          onDelete: () => _deleteTodo(context, todo.id),
                          onTap: () => _showEditTodoBottomSheet(context, todo),
                        );
                      },
                      childCount: state.pendingTodos.length,
                    ),
                  ),
                ],

                // Completed Tasks Section
                if (state.completedTodos.isNotEmpty) ...[
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        'Completed (${state.completedCount})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textSecondary,
                            ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final todo = state.completedTodos[index];
                        return TodoItemCard(
                          todo: todo,
                          onToggle: () => _toggleTodo(context, todo.id),
                          onDelete: () => _deleteTodo(context, todo.id),
                          onTap: () => _showEditTodoBottomSheet(context, todo),
                        );
                      },
                      childCount: state.completedTodos.length,
                    ),
                  ),
                ],

                // Bottom padding for FAB
                const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  void _showAddTodoBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddTodoBottomSheet(
        onAdd: (title, description, priority, dueDate) {
          context.read<TodoBloc>().add(
                TodoAdded(
                  title: title,
                  description: description,
                  priority: priority,
                  dueDate: dueDate,
                ),
              );
        },
      ),
    );
  }

  void _showEditTodoBottomSheet(BuildContext context, TodoEntity todo) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EditTodoBottomSheet(
        todo: todo,
        onSave: (updatedTodo) {
          context.read<TodoBloc>().add(TodoUpdated(todo: updatedTodo));
        },
      ),
    );
  }

  void _toggleTodo(BuildContext context, String id) {
    context.read<TodoBloc>().add(TodoStatusToggled(id: id));
  }

  void _deleteTodo(BuildContext context, String id) {
    context.read<TodoBloc>().add(TodoDeleted(id: id));
  }
}

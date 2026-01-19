import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/features/todo/data/models/todo_model.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> addTodo(TodoModel todo);
  Future<TodoModel> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
  Future<void> toggleTodoStatus(String id);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  final SharedPreferences _prefs;
  static const String _todosKey = 'cached_todos';
  static const String _isInitializedKey = 'todos_initialized';

  // In-memory cache
  List<TodoModel> _todos = [];
  bool _isLoaded = false;

  TodoLocalDataSourceImpl({required SharedPreferences prefs}) : _prefs = prefs;

  // Load todos from SharedPreferences
  Future<void> _loadFromStorage() async {
    if (_isLoaded) return;

    final todosJson = _prefs.getString(_todosKey);
    if (todosJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(todosJson);
        _todos = decoded.map((json) => TodoModel.fromJson(json)).toList();
      } catch (e) {
        _todos = [];
      }
    }

    // Initialize mock data only on first install
    final isInitialized = _prefs.getBool(_isInitializedKey) ?? false;
    if (!isInitialized) {
      _initMockData();
      await _saveToStorage();
      await _prefs.setBool(_isInitializedKey, true);
    }

    _isLoaded = true;
  }

  // Save todos to SharedPreferences
  Future<void> _saveToStorage() async {
    final todosJson = jsonEncode(_todos.map((t) => t.toJson()).toList());
    await _prefs.setString(_todosKey, todosJson);
  }

  // Initialize with mock data (only on first install)
  void _initMockData() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final twoDaysAgo = today.subtract(const Duration(days: 2));
    final threeDaysAgo = today.subtract(const Duration(days: 3));

    // Today's tasks
    _todos.addAll([
      TodoModel(
        id: 'mock-1',
        title: 'Complete Flutter project',
        description: 'Finish the todo app with all features',
        isCompleted: false,
        priority: TodoPriority.high,
        createdAt: today.add(const Duration(hours: 9)),
        dueDate: today,
      ),
      TodoModel(
        id: 'mock-2',
        title: 'Review pull requests',
        description: 'Check team PRs on GitHub',
        isCompleted: true,
        priority: TodoPriority.medium,
        createdAt: today.add(const Duration(hours: 10)),
        dueDate: null,
      ),
      TodoModel(
        id: 'mock-3',
        title: 'Team meeting at 2 PM',
        description: null,
        isCompleted: false,
        priority: TodoPriority.medium,
        createdAt: today.add(const Duration(hours: 8)),
        dueDate: today,
      ),
    ]);

    // Yesterday's tasks
    _todos.addAll([
      TodoModel(
        id: 'mock-4',
        title: 'Setup CI/CD pipeline',
        description: 'Configure GitHub Actions for automated testing',
        isCompleted: true,
        priority: TodoPriority.high,
        createdAt: yesterday.add(const Duration(hours: 9)),
        dueDate: yesterday,
      ),
      TodoModel(
        id: 'mock-5',
        title: 'Write unit tests',
        description: 'Add tests for auth and todo modules',
        isCompleted: true,
        priority: TodoPriority.medium,
        createdAt: yesterday.add(const Duration(hours: 11)),
        dueDate: null,
      ),
      TodoModel(
        id: 'mock-6',
        title: 'Update documentation',
        description: null,
        isCompleted: false,
        priority: TodoPriority.low,
        createdAt: yesterday.add(const Duration(hours: 14)),
        dueDate: yesterday,
      ),
    ]);

    // 2 days ago tasks
    _todos.addAll([
      TodoModel(
        id: 'mock-7',
        title: 'Design database schema',
        description: 'Create ERD for the application',
        isCompleted: true,
        priority: TodoPriority.high,
        createdAt: twoDaysAgo.add(const Duration(hours: 10)),
        dueDate: twoDaysAgo,
      ),
      TodoModel(
        id: 'mock-8',
        title: 'Client meeting',
        description: 'Discuss project requirements',
        isCompleted: true,
        priority: TodoPriority.high,
        createdAt: twoDaysAgo.add(const Duration(hours: 13)),
        dueDate: twoDaysAgo,
      ),
    ]);

    // 3 days ago tasks
    _todos.addAll([
      TodoModel(
        id: 'mock-9',
        title: 'Project kickoff',
        description: 'Initial planning and setup',
        isCompleted: true,
        priority: TodoPriority.high,
        createdAt: threeDaysAgo.add(const Duration(hours: 9)),
        dueDate: threeDaysAgo,
      ),
      TodoModel(
        id: 'mock-10',
        title: 'Setup development environment',
        description: 'Install Flutter, Android Studio, Xcode',
        isCompleted: true,
        priority: TodoPriority.medium,
        createdAt: threeDaysAgo.add(const Duration(hours: 11)),
        dueDate: null,
      ),
    ]);
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    await _loadFromStorage();
    // Sort by createdAt descending (newest first)
    final sortedTodos = List<TodoModel>.from(_todos)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedTodos;
  }

  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    await _loadFromStorage();
    _todos.add(todo);
    await _saveToStorage();
    return todo;
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    await _loadFromStorage();
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      await _saveToStorage();
      return todo;
    }
    throw Exception('Todo not found');
  }

  @override
  Future<void> deleteTodo(String id) async {
    await _loadFromStorage();
    _todos.removeWhere((t) => t.id == id);
    await _saveToStorage();
  }

  @override
  Future<void> toggleTodoStatus(String id) async {
    await _loadFromStorage();
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      final todo = _todos[index];
      _todos[index] = TodoModel(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        isCompleted: !todo.isCompleted,
        priority: todo.priority,
        createdAt: todo.createdAt,
        dueDate: todo.dueDate,
      );
      await _saveToStorage();
    }
  }
}

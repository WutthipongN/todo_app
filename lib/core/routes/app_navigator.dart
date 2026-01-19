import 'package:flutter/material.dart';
import 'package:todo_app/features/auth/presentation/pages/home_page.dart';
import 'package:todo_app/features/auth/presentation/pages/login_page.dart';
import 'package:todo_app/features/todo/presentation/pages/todo_list_page.dart';

/// Navigation helper for the entire app
class AppNavigator {
  AppNavigator._();

  //============================================================
  // Auth Navigation
  //============================================================

  /// Navigate to login page with replacement
  static void toLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  /// Navigate to home page with replacement
  static void toHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  //============================================================
  // Todo Navigation
  //============================================================

  /// Navigate to todo list page
  static void toTodoList(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TodoListPage()),
    );
  }

  /// Navigate to todo list page with replacement
  static void toTodoListReplacement(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const TodoListPage()),
    );
  }

  //============================================================
  // Generic Navigation
  //============================================================

  /// Navigate to a page with replacement
  static void navigateWithReplacement(BuildContext context, Widget page) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Navigate to a page (push)
  static void navigateTo(BuildContext context, Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Pop current page
  static void goBack(BuildContext context) {
    Navigator.of(context).pop();
  }

  /// Pop with result
  static void goBackWithResult<T>(BuildContext context, T result) {
    Navigator.of(context).pop(result);
  }

  /// Pop until reaching the first route
  static void goToRoot(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  /// Pop and push replacement
  static void popAndPush(BuildContext context, Widget page) {
    Navigator.of(context).pop();
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Check if can pop
  static bool canPop(BuildContext context) {
    return Navigator.of(context).canPop();
  }
}

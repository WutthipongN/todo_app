import 'package:flutter/material.dart';
import 'package:todo_app/features/auth/presentation/pages/home_page.dart';
import 'package:todo_app/features/auth/presentation/pages/login_page.dart';
import 'package:todo_app/features/todo/presentation/pages/todo_list_page.dart';
import 'package:todo_app/core/routes/app_routes.dart';

/// Route generator for the entire app
class AppRouteGenerator {
  AppRouteGenerator._();

  /// Generate route based on route settings
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Auth routes
      case AppRoutes.login:
        return _buildRoute(const LoginPage(), settings);
      case AppRoutes.home:
        return _buildRoute(const HomePage(), settings);

      // Todo routes
      case AppRoutes.todoList:
        return _buildRoute(const TodoListPage(), settings);

      default:
        return _buildErrorRoute(settings);
    }
  }

  /// Build material page route
  static MaterialPageRoute<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return MaterialPageRoute(
      builder: (_) => page,
      settings: settings,
    );
  }

  /// Build error route for unknown routes
  static MaterialPageRoute<dynamic> _buildErrorRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(
          child: Text('Route not found: ${settings.name}'),
        ),
      ),
      settings: settings,
    );
  }

  /// Build route with slide transition
  static PageRouteBuilder<dynamic> buildSlideRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  /// Build route with fade transition
  static PageRouteBuilder<dynamic> buildFadeRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  /// Build route with scale transition
  static PageRouteBuilder<dynamic> buildScaleRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          ),
          child: child,
        );
      },
    );
  }
}

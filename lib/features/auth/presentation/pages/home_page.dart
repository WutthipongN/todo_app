import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/widgets/widgets.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:todo_app/core/routes/app_navigator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          AppNavigator.toLogin(context);
        }
      },
      builder: (context, state) {
        final user = state is AuthAuthenticated ? state.user : null;
        final isLoading = state is AuthLoading;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: isLoading
                    ? null
                    : () {
                        context.read<AuthBloc>().add(const AuthSignOutRequested());
                      },
              ),
            ],
          ),
          body: LoadingOverlay(
            isLoading: isLoading,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // User Avatar
                    _buildAvatar(user?.photoUrl),
                    const SizedBox(height: 24),
                    // Welcome Message
                    Text(
                      'Welcome!',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    // User Name
                    Text(
                      user?.displayName ?? 'User',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    // User Email
                    Text(
                      user?.email ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade500,
                          ),
                    ),
                    const SizedBox(height: 32),
                    // Sign Out Button
                    CustomButton(
                      text: 'Sign Out',
                      onPressed: () {
                        context.read<AuthBloc>().add(const AuthSignOutRequested());
                      },
                      isLoading: isLoading,
                      backgroundColor: Colors.red.shade400,
                      width: 200,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAvatar(String? photoUrl) {
    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.blue.shade100,
      backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
      child: photoUrl == null
          ? Icon(
              Icons.person,
              size: 50,
              color: Colors.blue.shade600,
            )
          : null,
    );
  }
}

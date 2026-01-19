import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/widgets/widgets.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:todo_app/core/routes/app_navigator.dart';
import 'package:todo_app/util/auth_snackbar.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          AppNavigator.toHome(context);
        } else if (state is AuthError) {
          AuthSnackbar.showError(context, state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Scaffold(
          body: LoadingOverlay(
            isLoading: isLoading,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(),
                    // Logo / App Icon
                    _buildLogo(),
                    const SizedBox(height: 24),
                    // Title
                    _buildTitle(),
                    const SizedBox(height: 8),
                    // Subtitle
                    _buildSubtitle(),
                    const Spacer(),
                    // Apple Sign In Button
                    AppleSignInButton(
                      onPressed: () {
                        context
                            .read<AuthBloc>()
                            .add(const AuthAppleSignInRequested());
                      },
                      isLoading: isLoading,
                    ),
                    const SizedBox(height: 12),
                    // Google Sign In Button
                    GoogleSignInButton(
                      onPressed: () {
                        context
                            .read<AuthBloc>()
                            .add(const AuthGoogleSignInRequested());
                      },
                      isLoading: isLoading,
                    ),
                    const SizedBox(height: 16),
                    // Terms and Conditions
                    _buildTermsText(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check_circle_outline,
        size: 60,
        color: Colors.blue.shade600,
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'Todo App',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      'Organize your tasks efficiently',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 16,
        color: Colors.grey.shade600,
      ),
    );
  }

  Widget _buildTermsText() {
    return Text(
      'By signing in, you agree to our Terms of Service and Privacy Policy',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey.shade500,
      ),
    );
  }
}

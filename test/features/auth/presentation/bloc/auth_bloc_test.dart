import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/core/error/failures.dart';
import 'package:todo_app/core/usecases/usecase.dart';
import 'package:todo_app/features/auth/domain/entities/user_entity.dart';
import 'package:todo_app/features/auth/domain/usecases/get_current_user.dart';
import 'package:todo_app/features/auth/domain/usecases/sign_in_with_apple.dart';
import 'package:todo_app/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:todo_app/features/auth/domain/usecases/sign_out.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_state.dart';

class MockSignInWithGoogle extends Mock implements SignInWithGoogle {}

class MockSignInWithApple extends Mock implements SignInWithApple {}

class MockSignOut extends Mock implements SignOut {}

class MockGetCurrentUser extends Mock implements GetCurrentUser {}

void main() {
  late AuthBloc bloc;
  late MockSignInWithGoogle mockSignInWithGoogle;
  late MockSignInWithApple mockSignInWithApple;
  late MockSignOut mockSignOut;
  late MockGetCurrentUser mockGetCurrentUser;

  setUp(() {
    mockSignInWithGoogle = MockSignInWithGoogle();
    mockSignInWithApple = MockSignInWithApple();
    mockSignOut = MockSignOut();
    mockGetCurrentUser = MockGetCurrentUser();

    bloc = AuthBloc(
      signInWithGoogle: mockSignInWithGoogle,
      signInWithApple: mockSignInWithApple,
      signOut: mockSignOut,
      getCurrentUser: mockGetCurrentUser,
    );
  });

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  tearDown(() {
    bloc.close();
  });

  const testUser = UserEntity(
    id: 'user-123',
    email: 'test@example.com',
    displayName: 'Test User',
  );

  group('AuthBloc', () {
    test('initial state is AuthInitial', () {
      expect(bloc.state, const AuthInitial());
    });

    group('AuthCheckRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when user is logged in',
        build: () {
          when(() => mockGetCurrentUser(any()))
              .thenAnswer((_) async => const Right(testUser));
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthCheckRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthAuthenticated(testUser),
        ],
        verify: (_) {
          verify(() => mockGetCurrentUser(any())).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when user is null',
        build: () {
          when(() => mockGetCurrentUser(any()))
              .thenAnswer((_) async => const Right(null));
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthCheckRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthUnauthenticated(),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when check fails',
        build: () {
          when(() => mockGetCurrentUser(any()))
              .thenAnswer((_) async => const Left(AuthFailure()));
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthCheckRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthUnauthenticated(),
        ],
      );
    });

    group('AuthGoogleSignInRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when sign in successful',
        build: () {
          when(() => mockSignInWithGoogle(any()))
              .thenAnswer((_) async => const Right(testUser));
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthGoogleSignInRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthAuthenticated(testUser),
        ],
        verify: (_) {
          verify(() => mockSignInWithGoogle(any())).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthError] when sign in fails',
        build: () {
          when(() => mockSignInWithGoogle(any())).thenAnswer(
            (_) async => const Left(GoogleSignInFailure('Sign in cancelled')),
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthGoogleSignInRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthError('Sign in cancelled'),
        ],
      );
    });

    group('AuthAppleSignInRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when sign in successful',
        build: () {
          when(() => mockSignInWithApple(any()))
              .thenAnswer((_) async => const Right(testUser));
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthAppleSignInRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthAuthenticated(testUser),
        ],
        verify: (_) {
          verify(() => mockSignInWithApple(any())).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthError] when sign in fails',
        build: () {
          when(() => mockSignInWithApple(any())).thenAnswer(
            (_) async => const Left(AppleSignInFailure('Sign in failed')),
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthAppleSignInRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthError('Sign in failed'),
        ],
      );
    });

    group('AuthSignOutRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when sign out successful',
        build: () {
          when(() => mockSignOut(any()))
              .thenAnswer((_) async => const Right(null));
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthSignOutRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthUnauthenticated(),
        ],
        verify: (_) {
          verify(() => mockSignOut(any())).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthError] when sign out fails',
        build: () {
          when(() => mockSignOut(any())).thenAnswer(
            (_) async => const Left(AuthFailure('Sign out failed')),
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const AuthSignOutRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthError('Sign out failed'),
        ],
      );
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/auth/domain/entities/user_entity.dart';
import 'package:todo_app/features/auth/presentation/bloc/auth_state.dart';

void main() {
  group('AuthState', () {
    const testUser = UserEntity(
      id: 'user-123',
      email: 'test@example.com',
      displayName: 'Test User',
    );

    group('AuthInitial', () {
      test('two instances are equal', () {
        const state1 = AuthInitial();
        const state2 = AuthInitial();
        expect(state1, equals(state2));
      });
    });

    group('AuthLoading', () {
      test('two instances are equal', () {
        const state1 = AuthLoading();
        const state2 = AuthLoading();
        expect(state1, equals(state2));
      });
    });

    group('AuthAuthenticated', () {
      test('contains user', () {
        const state = AuthAuthenticated(testUser);
        expect(state.user, testUser);
      });

      test('two states with same user are equal', () {
        const state1 = AuthAuthenticated(testUser);
        const state2 = AuthAuthenticated(testUser);
        expect(state1, equals(state2));
      });

      test('two states with different users are not equal', () {
        const state1 = AuthAuthenticated(testUser);
        const state2 = AuthAuthenticated(UserEntity(
          id: 'different-id',
          email: 'different@example.com',
        ));
        expect(state1, isNot(equals(state2)));
      });
    });

    group('AuthUnauthenticated', () {
      test('two instances are equal', () {
        const state1 = AuthUnauthenticated();
        const state2 = AuthUnauthenticated();
        expect(state1, equals(state2));
      });
    });

    group('AuthError', () {
      test('contains error message', () {
        const state = AuthError('Authentication failed');
        expect(state.message, 'Authentication failed');
      });

      test('two states with same message are equal', () {
        const state1 = AuthError('Error');
        const state2 = AuthError('Error');
        expect(state1, equals(state2));
      });

      test('two states with different messages are not equal', () {
        const state1 = AuthError('Error 1');
        const state2 = AuthError('Error 2');
        expect(state1, isNot(equals(state2)));
      });
    });
  });
}

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/core/error/failures.dart';
import 'package:todo_app/core/usecases/usecase.dart';
import 'package:todo_app/features/auth/domain/entities/user_entity.dart';
import 'package:todo_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:todo_app/features/auth/domain/usecases/sign_in_with_google.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late SignInWithGoogle usecase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    usecase = SignInWithGoogle(mockRepository);
  });

  const testUser = UserEntity(
    id: 'user-123',
    email: 'test@example.com',
    displayName: 'Test User',
  );

  group('SignInWithGoogle', () {
    test('should return user when sign in is successful', () async {
      // Arrange
      when(() => mockRepository.signInWithGoogle())
          .thenAnswer((_) async => const Right(testUser));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, const Right(testUser));
      verify(() => mockRepository.signInWithGoogle()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when sign in fails', () async {
      // Arrange
      const failure = GoogleSignInFailure('Sign in cancelled');
      when(() => mockRepository.signInWithGoogle())
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.signInWithGoogle()).called(1);
    });

    test('should return AuthFailure when authentication error occurs', () async {
      // Arrange
      const failure = AuthFailure('Authentication error');
      when(() => mockRepository.signInWithGoogle())
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, const Left(failure));
    });
  });
}

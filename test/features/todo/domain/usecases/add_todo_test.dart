import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/core/error/failures.dart';
import 'package:todo_app/features/todo/domain/entities/todo_entity.dart';
import 'package:todo_app/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo_app/features/todo/domain/usecases/add_todo.dart';

class MockTodoRepository extends Mock implements TodoRepository {}

void main() {
  late AddTodo usecase;
  late MockTodoRepository mockRepository;

  setUp(() {
    mockRepository = MockTodoRepository();
    usecase = AddTodo(mockRepository);
  });

  final testTodo = TodoEntity(
    id: '1',
    title: 'Test Todo',
    createdAt: DateTime.now(),
  );

  group('AddTodo', () {
    test('should add todo through repository', () async {
      // Arrange
      when(() => mockRepository.addTodo(testTodo))
          .thenAnswer((_) async => Right(testTodo));

      // Act
      final result = await usecase(AddTodoParams(todo: testTodo));

      // Assert
      expect(result, Right(testTodo));
      verify(() => mockRepository.addTodo(testTodo)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when repository fails', () async {
      // Arrange
      const failure = CacheFailure('Failed to add todo');
      when(() => mockRepository.addTodo(testTodo))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await usecase(AddTodoParams(todo: testTodo));

      // Assert
      expect(result, const Left(failure));
    });
  });

  group('AddTodoParams', () {
    test('props contains todo', () {
      final params = AddTodoParams(todo: testTodo);
      expect(params.props, [testTodo]);
    });

    test('two params with same todo are equal', () {
      final params1 = AddTodoParams(todo: testTodo);
      final params2 = AddTodoParams(todo: testTodo);
      expect(params1, equals(params2));
    });
  });
}

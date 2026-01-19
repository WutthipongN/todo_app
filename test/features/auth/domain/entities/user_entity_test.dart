import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/auth/domain/entities/user_entity.dart';

void main() {
  group('UserEntity', () {
    test('creates entity with required fields', () {
      const user = UserEntity(
        id: 'user-123',
        email: 'test@example.com',
      );

      expect(user.id, 'user-123');
      expect(user.email, 'test@example.com');
      expect(user.displayName, isNull);
      expect(user.photoUrl, isNull);
    });

    test('creates entity with all fields', () {
      const user = UserEntity(
        id: 'user-123',
        email: 'test@example.com',
        displayName: 'Test User',
        photoUrl: 'https://example.com/photo.jpg',
      );

      expect(user.id, 'user-123');
      expect(user.email, 'test@example.com');
      expect(user.displayName, 'Test User');
      expect(user.photoUrl, 'https://example.com/photo.jpg');
    });

    group('equality', () {
      test('two entities with same props are equal', () {
        const user1 = UserEntity(
          id: 'user-123',
          email: 'test@example.com',
          displayName: 'Test User',
        );
        const user2 = UserEntity(
          id: 'user-123',
          email: 'test@example.com',
          displayName: 'Test User',
        );

        expect(user1, equals(user2));
      });

      test('two entities with different ids are not equal', () {
        const user1 = UserEntity(
          id: 'user-123',
          email: 'test@example.com',
        );
        const user2 = UserEntity(
          id: 'user-456',
          email: 'test@example.com',
        );

        expect(user1, isNot(equals(user2)));
      });

      test('two entities with different emails are not equal', () {
        const user1 = UserEntity(
          id: 'user-123',
          email: 'test1@example.com',
        );
        const user2 = UserEntity(
          id: 'user-123',
          email: 'test2@example.com',
        );

        expect(user1, isNot(equals(user2)));
      });
    });

    group('props', () {
      test('props contains all fields', () {
        const user = UserEntity(
          id: 'user-123',
          email: 'test@example.com',
          displayName: 'Test User',
          photoUrl: 'https://example.com/photo.jpg',
        );

        expect(user.props, [
          'user-123',
          'test@example.com',
          'Test User',
          'https://example.com/photo.jpg',
        ]);
      });

      test('props handles null values', () {
        const user = UserEntity(
          id: 'user-123',
          email: 'test@example.com',
        );

        expect(user.props, ['user-123', 'test@example.com', null, null]);
      });
    });
  });
}

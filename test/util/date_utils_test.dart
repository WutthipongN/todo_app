import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/util/date_utils.dart';

void main() {
  group('TodoDateUtils', () {
    group('isSameDay', () {
      test('returns true for same day', () {
        final date1 = DateTime(2026, 1, 19, 10, 30);
        final date2 = DateTime(2026, 1, 19, 15, 45);

        expect(TodoDateUtils.isSameDay(date1, date2), isTrue);
      });

      test('returns false for different days', () {
        final date1 = DateTime(2026, 1, 19);
        final date2 = DateTime(2026, 1, 20);

        expect(TodoDateUtils.isSameDay(date1, date2), isFalse);
      });

      test('returns false for different months', () {
        final date1 = DateTime(2026, 1, 19);
        final date2 = DateTime(2026, 2, 19);

        expect(TodoDateUtils.isSameDay(date1, date2), isFalse);
      });

      test('returns false for different years', () {
        final date1 = DateTime(2026, 1, 19);
        final date2 = DateTime(2025, 1, 19);

        expect(TodoDateUtils.isSameDay(date1, date2), isFalse);
      });
    });

    group('getWeekdayName', () {
      test('returns Mon for weekday 1', () {
        expect(TodoDateUtils.getWeekdayName(1), 'Mon');
      });

      test('returns Sun for weekday 7', () {
        expect(TodoDateUtils.getWeekdayName(7), 'Sun');
      });

      test('returns Wed for weekday 3', () {
        expect(TodoDateUtils.getWeekdayName(3), 'Wed');
      });
    });

    group('getMonthName', () {
      test('returns Jan for month 1', () {
        expect(TodoDateUtils.getMonthName(1), 'Jan');
      });

      test('returns Dec for month 12', () {
        expect(TodoDateUtils.getMonthName(12), 'Dec');
      });

      test('returns Jun for month 6', () {
        expect(TodoDateUtils.getMonthName(6), 'Jun');
      });
    });

    group('dateOnly', () {
      test('removes time component', () {
        final dateWithTime = DateTime(2026, 1, 19, 14, 30, 45);
        final dateOnly = TodoDateUtils.dateOnly(dateWithTime);

        expect(dateOnly.year, 2026);
        expect(dateOnly.month, 1);
        expect(dateOnly.day, 19);
        expect(dateOnly.hour, 0);
        expect(dateOnly.minute, 0);
        expect(dateOnly.second, 0);
      });
    });

    group('formatDate', () {
      test('formats date correctly', () {
        final date = DateTime(2026, 1, 19);
        expect(TodoDateUtils.formatDate(date), '19 Jan 2026');
      });

      test('formats single digit day correctly', () {
        final date = DateTime(2026, 3, 5);
        expect(TodoDateUtils.formatDate(date), '5 Mar 2026');
      });
    });

    group('formatDateShort', () {
      test('formats date with padding', () {
        final date = DateTime(2026, 1, 5);
        expect(TodoDateUtils.formatDateShort(date), '05/01/2026');
      });

      test('formats date without padding needed', () {
        final date = DateTime(2026, 12, 25);
        expect(TodoDateUtils.formatDateShort(date), '25/12/2026');
      });
    });

    group('isFutureDate', () {
      test('returns true for future date', () {
        final futureDate = DateTime.now().add(const Duration(days: 1));
        final futureDateOnly = DateTime(
          futureDate.year,
          futureDate.month,
          futureDate.day,
        );

        expect(TodoDateUtils.isFutureDate(futureDateOnly), isTrue);
      });

      test('returns false for past date', () {
        final pastDate = DateTime.now().subtract(const Duration(days: 1));
        final pastDateOnly = DateTime(
          pastDate.year,
          pastDate.month,
          pastDate.day,
        );

        expect(TodoDateUtils.isFutureDate(pastDateOnly), isFalse);
      });

      test('returns false for today', () {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        expect(TodoDateUtils.isFutureDate(today), isFalse);
      });
    });

    group('getDayLabel', () {
      test('returns Today for current date', () {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        expect(TodoDateUtils.getDayLabel(today), 'Today');
      });

      test('returns Yesterday for previous date', () {
        final now = DateTime.now();
        final yesterday = DateTime(now.year, now.month, now.day)
            .subtract(const Duration(days: 1));

        expect(TodoDateUtils.getDayLabel(yesterday), 'Yesterday');
      });

      test('returns Tomorrow for next date', () {
        final now = DateTime.now();
        final tomorrow = DateTime(now.year, now.month, now.day)
            .add(const Duration(days: 1));

        expect(TodoDateUtils.getDayLabel(tomorrow), 'Tomorrow');
      });

      test('returns weekday name for other dates', () {
        final now = DateTime.now();
        final twoDaysAgo = DateTime(now.year, now.month, now.day)
            .subtract(const Duration(days: 2));

        final result = TodoDateUtils.getDayLabel(twoDaysAgo);
        expect(
          ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
          contains(result),
        );
      });
    });
  });
}

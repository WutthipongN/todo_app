import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/presentation/widgets/date_selector.dart';

void main() {
  group('DateSelector', () {
    late DateTime today;
    late DateTime yesterday;
    late DateTime tomorrow;
    late List<DateTime> availableDates;

    setUp(() {
      final now = DateTime.now();
      today = DateTime(now.year, now.month, now.day);
      yesterday = today.subtract(const Duration(days: 1));
      tomorrow = today.add(const Duration(days: 1));
      availableDates = [tomorrow, today, yesterday];
    });

    Widget createWidget({
      required DateTime selectedDate,
      required List<DateTime> dates,
      ValueChanged<DateTime>? onDateSelected,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 120,
            child: DateSelector(
              selectedDate: selectedDate,
              availableDates: dates,
              onDateSelected: onDateSelected ?? (_) {},
            ),
          ),
        ),
      );
    }

    testWidgets('displays "Today" for current date', (tester) async {
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: availableDates,
      ));

      expect(find.text('Today'), findsOneWidget);
    });

    testWidgets('displays "Yesterday" for previous date', (tester) async {
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: availableDates,
      ));

      expect(find.text('Yesterday'), findsOneWidget);
    });

    testWidgets('displays "Tomorrow" for next date', (tester) async {
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: availableDates,
      ));

      expect(find.text('Tomorrow'), findsOneWidget);
    });

    testWidgets('displays day number for each date', (tester) async {
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: [today],
      ));

      expect(find.text(today.day.toString()), findsOneWidget);
    });

    testWidgets('calls onDateSelected when date is tapped', (tester) async {
      DateTime? selectedDate;
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: availableDates,
        onDateSelected: (date) => selectedDate = date,
      ));

      await tester.tap(find.text('Yesterday'));
      await tester.pump();

      expect(selectedDate, equals(yesterday));
    });

    testWidgets('displays correct number of date items', (tester) async {
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: availableDates,
      ));

      // Find all AnimatedContainer widgets (each date item uses one)
      final dateItems = find.byType(AnimatedContainer);
      expect(dateItems, findsNWidgets(3));
    });

    testWidgets('uses ListView for horizontal scrolling', (tester) async {
      await tester.pumpWidget(createWidget(
        selectedDate: today,
        dates: availableDates,
      ));

      final listView = tester.widget<ListView>(find.byType(ListView));
      expect(listView.scrollDirection, Axis.horizontal);
    });
  });
}

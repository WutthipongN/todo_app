import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_stats_card.dart';

void main() {
  group('TodoStatsCard', () {
    Widget createWidget({
      int totalCount = 10,
      int completedCount = 5,
      int pendingCount = 5,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: TodoStatsCard(
            totalCount: totalCount,
            completedCount: completedCount,
            pendingCount: pendingCount,
          ),
        ),
      );
    }

    testWidgets('displays "Today\'s Progress" title', (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.text("Today's Progress"), findsOneWidget);
    });

    testWidgets('displays total count', (tester) async {
      await tester.pumpWidget(createWidget(totalCount: 15));

      expect(find.text('15'), findsOneWidget);
      expect(find.text('Total'), findsOneWidget);
    });

    testWidgets('displays completed count', (tester) async {
      await tester.pumpWidget(createWidget(completedCount: 7));

      expect(find.text('7'), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
    });

    testWidgets('displays pending count', (tester) async {
      await tester.pumpWidget(createWidget(pendingCount: 3));

      expect(find.text('3'), findsOneWidget);
      expect(find.text('Pending'), findsOneWidget);
    });

    testWidgets('displays correct percentage', (tester) async {
      await tester.pumpWidget(createWidget(
        totalCount: 10,
        completedCount: 5,
        pendingCount: 5,
      ));

      expect(find.text('50%'), findsOneWidget);
    });

    testWidgets('displays 0% when no tasks', (tester) async {
      await tester.pumpWidget(createWidget(
        totalCount: 0,
        completedCount: 0,
        pendingCount: 0,
      ));

      expect(find.text('0%'), findsOneWidget);
    });

    testWidgets('displays 100% when all tasks completed', (tester) async {
      await tester.pumpWidget(createWidget(
        totalCount: 5,
        completedCount: 5,
        pendingCount: 0,
      ));

      expect(find.text('100%'), findsOneWidget);
    });

    testWidgets('contains LinearProgressIndicator', (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('displays stat icons', (tester) async {
      await tester.pumpWidget(createWidget());

      expect(find.byIcon(Icons.list_alt), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      expect(find.byIcon(Icons.pending_actions), findsOneWidget);
    });
  });
}

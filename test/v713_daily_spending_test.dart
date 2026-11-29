// Hisaab Kitaab — v7.13 tests: daily spending chart (pure
// logic) and the Summary tab card (widget).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashwise_ai/features/expenses/data/daily_spending.dart';
import 'package:cashwise_ai/features/expenses/data/expense_store.dart';
import 'package:cashwise_ai/features/expenses/models/expense.dart';
import 'package:cashwise_ai/features/expenses/presentation/statistics_screen.dart';

Expense expense(
  String id,
  double amount,
  String category,
  DateTime date,
) =>
    Expense(
      id: id,
      title: id,
      amountPkr: amount,
      category: category,
      date: date,
    );

void main() {
  group('daily spending totals', () {
    test('one entry per day, empty days are 0', () {
      final totals = daysInMonthTotals(
        [
          expense('a', 5000, 'Food', DateTime(2026, 11, 5)),
          expense('b', 2000, 'Transport', DateTime(2026, 11, 5)),
          expense('c', 3000, 'Food', DateTime(2026, 11, 12)),
        ],
        now: DateTime(2026, 11, 14),
      );
      // November has 30 days.
      expect(totals.length, 30);
      expect(totals.map((t) => t.day).toList(),
          List.generate(30, (i) => i + 1));
      expect(totals[4].total, 7000); // day 5: both expenses.
      expect(totals[11].total, 3000); // day 12.
      expect(totals[0].total, 0); // day 1: nothing spent.
      expect(totals[29].total, 0); // day 30: nothing spent.
    });

    test('expenses from other months are ignored', () {
      final totals = daysInMonthTotals(
        [
          expense('old', 99999, 'Food', DateTime(2026, 10, 31)),
          expense('new', 4000, 'Food', DateTime(2026, 11, 1)),
        ],
        now: DateTime(2026, 11, 14),
      );
      expect(totals.first.total, 4000);
      expect(totals.where((t) => t.total > 0).length, 1);
    });

    test('February: 28 days, 29 in a leap year', () {
      final feb26 = daysInMonthTotals(
        [],
        now: DateTime(2026, 2, 10),
      );
      expect(feb26.length, 28);
      expect(feb26.every((t) => t.total == 0), isTrue);

      final feb28 = daysInMonthTotals(
        [expense('a', 1000, 'Food', DateTime(2028, 2, 29))],
        now: DateTime(2028, 2, 10),
      );
      expect(feb28.length, 29);
      expect(feb28.last.total, 1000);
    });

    test('January has 31 days', () {
      final totals = daysInMonthTotals(
        [expense('a', 1000, 'Food', DateTime(2027, 1, 31))],
        now: DateTime(2027, 1, 10),
      );
      expect(totals.length, 31);
      expect(totals.last.day, 31);
      expect(totals.last.total, 1000);
    });
  });

  group('busiest day', () {
    test('picks the highest-spend day', () {
      final best = busiestDay(
        [
          expense('a', 5000, 'Food', DateTime(2026, 11, 5)),
          expense('b', 9000, 'Shopping', DateTime(2026, 11, 12)),
          expense('c', 2000, 'Food', DateTime(2026, 11, 20)),
        ],
        now: DateTime(2026, 11, 14),
      );
      expect(best, isNotNull);
      expect(best!.day, 12);
      expect(best.total, 9000);
    });

    test('a tie goes to the earliest day', () {
      final best = busiestDay(
        [
          expense('a', 5000, 'Food', DateTime(2026, 11, 5)),
          expense('b', 5000, 'Shopping', DateTime(2026, 11, 12)),
        ],
        now: DateTime(2026, 11, 14),
      );
      expect(best!.day, 5);
    });

    test('nothing spent: no busiest day', () {
      expect(
        busiestDay([], now: DateTime(2026, 11, 14)),
        isNull,
      );
      expect(
        busiestDay(
          [expense('a', 5000, 'Food', DateTime(2026, 10, 5))],
          now: DateTime(2026, 11, 14),
        ),
        isNull,
      );
    });
  });

  group('Summary tab shows the daily spending card', () {
    Future<ExpenseStore> makeStore() async {
      SharedPreferences.setMockInitialValues({});
      final store = ExpenseStore();
      await store.load();
      await store.register(
        name: 'Malik Ali Raza',
        email: 'melicalyraza5@gmail.com',
        password: 'Strong1!',
      );
      await store.addBudget(50000, name: 'Home');
      return store;
    }

    testWidgets('card renders with the busiest day named',
        (tester) async {
      final store = await makeStore();
      final now = DateTime.now();
      await store.addExpense(
        Expense(
          id: 'e1',
          title: 'Groceries',
          amountPkr: 8000,
          category: 'Food',
          date: DateTime(now.year, now.month, 5),
        ),
      );
      await store.addExpense(
        Expense(
          id: 'e2',
          title: 'Bus',
          amountPkr: 2000,
          category: 'Transport',
          date: DateTime(now.year, now.month, 12),
        ),
      );

      await tester.pumpWidget(
        ChangeNotifierProvider<ExpenseStore>.value(
          value: store,
          child: const MaterialApp(
            home: StatisticsScreen(initialTab: 2),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Spending by day'), findsOneWidget);
      // The busiest day is the 5th, at Rs. 8,000.
      expect(find.textContaining('Busiest day'), findsOneWidget);
      expect(find.text('Rs. 8,000'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('no expenses: card shows the empty state',
        (tester) async {
      final store = await makeStore();

      await tester.pumpWidget(
        ChangeNotifierProvider<ExpenseStore>.value(
          value: store,
          child: const MaterialApp(
            home: StatisticsScreen(initialTab: 2),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Spending by day'), findsOneWidget);
      // The monthly trend card shares the same empty text.
      expect(find.text('No expenses yet.'), findsWidgets);
      expect(find.textContaining('Busiest day'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}

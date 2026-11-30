// Hisaab Kitaab — v7.14 tests: category caps at a glance
// (pure logic) and the Summary tab card (widget).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashwise_ai/features/expenses/data/category_spending.dart';
import 'package:cashwise_ai/features/expenses/data/expense_store.dart';
import 'package:cashwise_ai/features/expenses/models/category_cap.dart';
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

CategoryCap cap(String category, double amount) => CategoryCap(
      category: category,
      amount: amount,
      budgetId: 'b1',
    );

void main() {
  group('category cap statuses', () {
    test('spent categories and capped categories, biggest first', () {
      final statuses = categoryCapStatuses(
        [
          expense('a', 12000, 'Food', DateTime(2026, 11, 5)),
          expense('b', 2000, 'Transport', DateTime(2026, 11, 12)),
          expense('c', 3000, 'Food', DateTime(2026, 11, 20)),
        ],
        [cap('Food', 10000), cap('Health', 5000)],
        now: DateTime(2026, 11, 14),
      );
      // Food spent 15,000, Transport 2,000, Health 0 but capped.
      expect(statuses.map((s) => s.category).toList(),
          ['Food', 'Transport', 'Health']);
      expect(statuses[0].spent, 15000);
      expect(statuses[0].cap, 10000);
      expect(statuses[1].cap, isNull); // Transport has no cap.
      expect(statuses[2].spent, 0);
      expect(statuses[2].cap, 5000);
    });

    test('over-cap math: percent, flag and amount over', () {
      final statuses = categoryCapStatuses(
        [expense('a', 12000, 'Food', DateTime(2026, 11, 5))],
        [cap('Food', 10000)],
        now: DateTime(2026, 11, 14),
      );
      final food = statuses.single;
      expect(food.percentUsed, 1.2);
      expect(food.isOverCap, isTrue);
      expect(food.overBy, 2000);
    });

    test('at the cap is not over; under the cap has no over-by', () {
      final statuses = categoryCapStatuses(
        [
          expense('a', 10000, 'Food', DateTime(2026, 11, 5)),
          expense('b', 4000, 'Bills', DateTime(2026, 11, 6)),
        ],
        [cap('Food', 10000), cap('Bills', 5000)],
        now: DateTime(2026, 11, 14),
      );
      final food = statuses.firstWhere((s) => s.category == 'Food');
      expect(food.percentUsed, 1.0);
      expect(food.isOverCap, isFalse);
      expect(food.overBy, 0);
      final bills = statuses.firstWhere((s) => s.category == 'Bills');
      expect(bills.percentUsed, 0.8);
      expect(bills.isOverCap, isFalse);
      expect(bills.overBy, 0);
    });

    test('no cap: no percent, never over', () {
      final statuses = categoryCapStatuses(
        [expense('a', 9000, 'Shopping', DateTime(2026, 11, 5))],
        [],
        now: DateTime(2026, 11, 14),
      );
      final shopping = statuses.single;
      expect(shopping.hasCap, isFalse);
      expect(shopping.percentUsed, isNull);
      expect(shopping.isOverCap, isFalse);
      expect(shopping.overBy, 0);
    });

    test('a cap of 0 counts as no cap', () {
      final statuses = categoryCapStatuses(
        [expense('a', 100, 'Food', DateTime(2026, 11, 5))],
        [cap('Food', 0)],
        now: DateTime(2026, 11, 14),
      );
      expect(statuses.single.hasCap, isFalse);
      expect(statuses.single.cap, isNull);
    });

    test('expenses from other months are ignored', () {
      final statuses = categoryCapStatuses(
        [
          expense('old', 99999, 'Food', DateTime(2026, 10, 31)),
          expense('new', 4000, 'Food', DateTime(2026, 11, 1)),
        ],
        [cap('Food', 10000)],
        now: DateTime(2026, 11, 14),
      );
      expect(statuses.single.spent, 4000);
      expect(statuses.single.isOverCap, isFalse);
    });

    test('equal spend orders alphabetically', () {
      final statuses = categoryCapStatuses(
        [
          expense('a', 5000, 'Transport', DateTime(2026, 11, 5)),
          expense('b', 5000, 'Food', DateTime(2026, 11, 6)),
        ],
        [],
        now: DateTime(2026, 11, 14),
      );
      expect(statuses.map((s) => s.category).toList(),
          ['Food', 'Transport']);
    });

    test('nothing spent and no caps: empty list', () {
      expect(categoryCapStatuses([], [], now: DateTime(2026, 11, 14)),
          isEmpty);
      expect(
        categoryCapStatuses(
          [expense('a', 5000, 'Food', DateTime(2026, 10, 5))],
          [],
          now: DateTime(2026, 11, 14),
        ),
        isEmpty,
      );
    });
  });

  group('Summary tab shows the caps card', () {
    Future<ExpenseStore> makeStore() async {
      SharedPreferences.setMockInitialValues({});
      final store = ExpenseStore();
      await store.load();
      await store.register(
        name: 'Malik Ali Raza',
        email: 'melicalyraza5@gmail.com',
        password: 'test-password',
      );
      await store.addBudget(50000, name: 'Home');
      return store;
    }

    testWidgets('over-cap category is flagged, uncapped one is not',
        (tester) async {
      final store = await makeStore();
      final now = DateTime.now();
      final budgetId = store.activeBudget!.id;
      await store.setCategoryCap(CategoryCap(
        category: 'Food',
        amount: 10000,
        budgetId: budgetId,
      ));
      await store.addExpense(
        Expense(
          id: 'e1',
          title: 'Groceries',
          amountPkr: 12000,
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

      expect(find.text('Caps this month'), findsOneWidget);
      expect(find.text('Food'), findsWidgets);
      expect(find.text('Rs. 12,000'), findsWidgets);
      // Food is Rs. 2,000 over its Rs. 10,000 cap.
      expect(find.text('Over cap by Rs. 2,000'), findsOneWidget);
      expect(find.text('Monthly cap: Rs. 10,000'), findsOneWidget);
      // Transport has no cap.
      expect(find.text('No monthly cap'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('no expenses and no caps: card shows the empty state',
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

      expect(find.text('Caps this month'), findsOneWidget);
      // The daily spending card shares the same empty text.
      expect(find.text('No expenses yet.'), findsWidgets);
      expect(find.textContaining('Over cap by'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}

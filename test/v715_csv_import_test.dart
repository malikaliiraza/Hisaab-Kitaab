// Hisaab Kitaab — v7.15 tests: CSV expense import (parser,
// store import and the preview widget).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashwise_ai/core/localization.dart';
import 'package:cashwise_ai/features/expenses/data/csv_import.dart';
import 'package:cashwise_ai/features/expenses/data/expense_store.dart';
import 'package:cashwise_ai/features/expenses/models/expense.dart';
import 'package:cashwise_ai/features/expenses/presentation/csv_import_screen.dart';

const _header = 'Date,Title,Category,Budget,Amount (Rs.),Note';

CsvImportResult parse(
  String csv, {
  Map<String, String> budgets = const {},
  String fallback = 'fallback',
  Set<String> existingKeys = const {},
}) =>
    parseCsvImport(
      csv,
      knownCategories: expenseCategories,
      budgetIdsByName: budgets,
      fallbackBudgetId: fallback,
      existingKeys: existingKeys,
    );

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

void main() {
  group('parseCsvImport', () {
    test('round-trip of a real export parses back cleanly', () async {
      final store = await makeStore();
      final budgetId = store.activeBudget!.id;
      await store.addExpense(Expense(
        id: 'e1',
        title: 'Grocery, weekly shop',
        amountPkr: 1500,
        category: 'Food',
        date: DateTime(2026, 11, 20),
        budgetId: budgetId,
        note: 'Bought at the bazaar',
      ));
      await store.addExpense(Expense(
        id: 'e2',
        title: 'Bus ticket',
        amountPkr: 200,
        category: 'Transport',
        date: DateTime(2026, 11, 18),
        budgetId: budgetId,
      ));
      final csv = store.exportExpensesCsv();
      final result = parse(
        csv,
        budgets: {'home': budgetId},
        fallback: budgetId,
      );
      expect(result.validHeader, isTrue);
      expect(result.skipped, isEmpty);
      expect(result.expenses, hasLength(2));
      final first = result.expenses
          .firstWhere((e) => e.title == 'Grocery, weekly shop');
      expect(first.amountPkr, 1500);
      expect(first.category, 'Food');
      expect(first.date, DateTime(2026, 11, 20));
      expect(first.note, 'Bought at the bazaar');
      expect(first.budgetId, budgetId);
      final second = result.expenses
          .firstWhere((e) => e.title == 'Bus ticket');
      expect(second.note, isEmpty);
    });

    test('quoted title with a comma and escaped quotes', () {
      final result = parse(
        '$_header\n'
        '2026-11-20,"Lunch, ""best"" biryani",Food,Home,800,',
      );
      expect(result.validHeader, isTrue);
      expect(result.skipped, isEmpty);
      expect(result.expenses, hasLength(1));
      expect(result.expenses.first.title, 'Lunch, "best" biryani');
      expect(result.expenses.first.amountPkr, 800);
    });

    test('bad amount row is skipped, good rows still import', () {
      final result = parse(
        '$_header\n'
        '2026-11-20,Groceries,Food,Home,1500,\n'
        '2026-11-21,Not a number,Food,Home,abc,\n'
        '2026-11-22,Bus,Transport,Home,200,',
      );
      expect(result.expenses, hasLength(2));
      expect(result.skipped, hasLength(1));
      expect(result.skipped.first.line, 3);
      expect(result.skipped.first.reason, CsvSkipReason.badAmount);
    });

    test('2026-02-30 is rejected as a bad date', () {
      final result = parse(
        '$_header\n2026-02-30,Groceries,Food,Home,1500,',
      );
      expect(result.expenses, isEmpty);
      expect(result.skipped, hasLength(1));
      expect(result.skipped.first.reason, CsvSkipReason.badDate);
    });

    test('unknown category is skipped', () {
      final result = parse(
        '$_header\n2026-11-20,Rocket fuel,Space,Home,5000,',
      );
      expect(result.expenses, isEmpty);
      expect(result.skipped.first.reason, CsvSkipReason.unknownCategory);
    });

    test('empty title is skipped', () {
      final result = parse(
        '$_header\n2026-11-20,,Food,Home,500,',
      );
      expect(result.expenses, isEmpty);
      expect(result.skipped.first.reason, CsvSkipReason.emptyTitle);
    });

    test('wrong column count is skipped', () {
      final result = parse(
        '$_header\n2026-11-20,Groceries,Food,Home',
      );
      expect(result.expenses, isEmpty);
      expect(result.skipped.first.reason, CsvSkipReason.wrongColumns);
    });

    test('duplicate rows are skipped, in-file and against existing', () {
      const csv = '$_header\n'
          '2026-11-20,Groceries,Food,Home,1500,\n'
          '2026-11-20,Groceries,Food,Home,1500,\n'
          '2026-11-21,Bus,Transport,Home,200,';
      final inFile = parse(csv);
      expect(inFile.expenses, hasLength(2));
      expect(inFile.skipped, hasLength(1));
      expect(inFile.skipped.first.line, 3);
      expect(inFile.skipped.first.reason, CsvSkipReason.alreadyImported);

      final existing = inFile.expenses.first;
      final againstStore = parse(
        '$_header\n2026-11-20,Groceries,Food,Home,1500,',
        existingKeys: {csvExpenseKey(existing)},
      );
      expect(againstStore.expenses, isEmpty);
      expect(againstStore.skipped.first.reason,
          CsvSkipReason.alreadyImported);
    });

    test('invalid header gives validHeader false and empty lists', () {
      final result = parse(
        'Date,Title,Amount\n2026-11-20,Groceries,1500',
      );
      expect(result.validHeader, isFalse);
      expect(result.expenses, isEmpty);
      expect(result.skipped, isEmpty);
    });

    test('named budget wins, blank budget cell falls back', () {
      final result = parse(
        '$_header\n'
        '2026-11-20,Groceries,Food,Home,1500,\n'
        '2026-11-21,Bus,Transport,,200,',
        budgets: {'home': 'b-home'},
        fallback: 'b-fallback',
      );
      expect(result.expenses, hasLength(2));
      expect(result.expenses[0].budgetId, 'b-home');
      expect(result.expenses[1].budgetId, 'b-fallback');
    });

    test('CRLF line endings parse fine', () {
      final result = parse(
        '$_header\r\n2026-11-20,Groceries,Food,Home,1500,\r\n'
        '2026-11-21,Bus,Transport,Home,200,\r\n',
      );
      expect(result.validHeader, isTrue);
      expect(result.expenses, hasLength(2));
      expect(result.skipped, isEmpty);
    });

    test('category matches case-insensitively, keeps canonical casing',
        () {
      final result = parse(
        '$_header\n2026-11-20,Groceries,food,Home,1500,',
      );
      expect(result.expenses, hasLength(1));
      expect(result.expenses.first.category, 'Food');
    });
  });

  group('ExpenseStore.importExpenses', () {
    test('inserts parsed expenses and persists them', () async {
      final store = await makeStore();
      final budgetId = store.activeBudget!.id;
      final parsed = parse(
        '$_header\n'
        '2026-11-20,Groceries,Food,Home,1500,\n'
        '2026-11-21,Bus,Transport,Home,200,',
        budgets: {'home': budgetId},
        fallback: budgetId,
      );
      final inserted = await store.importExpenses(parsed.expenses);
      expect(inserted, 2);
      expect(store.expensesForBudget(budgetId), hasLength(2));
      expect(store.expensesForBudget(budgetId).first.title, 'Groceries');

      // A fresh store loads the same expenses back.
      final reloaded = ExpenseStore();
      await reloaded.load();
      expect(reloaded.expensesForBudget(budgetId), hasLength(2));
    });

    test('empty import returns 0 and changes nothing', () async {
      final store = await makeStore();
      expect(await store.importExpenses([]), 0);
      expect(store.allExpenses, isEmpty);
    });
  });

  group('CsvImportPreview widget', () {
    testWidgets('shows the ready count and the skipped row',
        (tester) async {
      final strings = appLocales.first;
      final result = CsvImportResult(
        expenses: [
          Expense(
            id: 'csv-1-0',
            title: 'Groceries',
            amountPkr: 1500,
            category: 'Food',
            date: DateTime(2026, 11, 20),
            budgetId: 'b1',
          ),
          Expense(
            id: 'csv-1-1',
            title: 'Bus',
            amountPkr: 200,
            category: 'Transport',
            date: DateTime(2026, 11, 21),
            budgetId: 'b1',
          ),
        ],
        skipped: const [
          CsvImportSkip(4, CsvSkipReason.badAmount),
        ],
        validHeader: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CsvImportPreview(
              result: result,
              strings: strings,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('2 expenses ready to import'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Rs. 1500'), findsOneWidget);
      expect(find.text('1 rows skipped'), findsOneWidget);
      expect(find.text('Line 4: invalid amount'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

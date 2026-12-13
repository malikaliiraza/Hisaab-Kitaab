// Hisaab Kitaab — v7.17 tests: Zakat Calculator.
//
// Pure calculation (above / below / exactly at nisab, gold
// vs silver basis, debts, zero-rate handling, 2.5% math,
// input parsing), persistence across a reload, backup
// round-trip (format version 10) with a v9 backup importing
// as an empty calculator, English + Urdu strings, and the
// screen itself (missing-rate message, live result, invalid
// input flagged, disclaimer shown).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashwise_ai/core/localization.dart';
import 'package:cashwise_ai/features/expenses/data/expense_store.dart';
import 'package:cashwise_ai/features/expenses/data/zakat_calculator.dart';
import 'package:cashwise_ai/features/expenses/models/zakat_inputs.dart';
import 'package:cashwise_ai/features/expenses/presentation/zakat_calculator_screen.dart';

void main() {
  group('zakat calculation', () {
    test('above gold nisab: zakat is 2.5% of wealth', () {
      final result = calculateZakat(ZakatInputs(
        cash: 1000000,
        goldRatePerGram: 10000,
      ));
      // Nisab: 87.48 g x Rs. 10,000 = Rs. 874,800.
      expect(result.nisabThreshold, 874800);
      expect(result.zakatableWealth, 1000000);
      expect(result.isRateMissing, isFalse);
      expect(result.isDue, isTrue);
      expect(result.zakatAmount, 25000);
    });

    test('below nisab: no zakat due', () {
      final result = calculateZakat(ZakatInputs(
        cash: 500000,
        goldRatePerGram: 10000,
      ));
      expect(result.isDue, isFalse);
      expect(result.zakatAmount, 0);
    });

    test('exactly at nisab counts as due', () {
      final result = calculateZakat(ZakatInputs(
        cash: 874800,
        goldRatePerGram: 10000,
      ));
      expect(result.isDue, isTrue);
      expect(result.zakatAmount, 21870);
    });

    test('silver basis uses the 612.36 g nisab', () {
      final result = calculateZakat(ZakatInputs(
        cash: 200000,
        silverRatePerGram: 300,
        nisabBasis: NisabBasis.silver,
      ));
      // Nisab: 612.36 g x Rs. 300 = Rs. 183,708.
      expect(result.nisabThreshold, closeTo(183708, 0.001));
      expect(result.isDue, isTrue);
      expect(result.zakatAmount, 5000);
    });

    test(
        'gold and silver holdings, trade goods and '
        'receivables all add to wealth', () {
      final result = calculateZakat(ZakatInputs(
        cash: 800000,
        goldGrams: 10, // x 10,000 = 100,000
        goldRatePerGram: 10000,
        silverGrams: 100, // x 300 = 30,000
        silverRatePerGram: 300,
        tradeGoods: 50000,
        receivables: 20000,
      ));
      expect(result.goldValue, 100000);
      expect(result.silverValue, 30000);
      expect(result.zakatableWealth, 1000000);
      expect(result.zakatAmount, 25000);
    });

    test('debts reduce wealth, and can take it below nisab', () {
      final result = calculateZakat(ZakatInputs(
        cash: 1000000,
        debts: 200000,
        goldRatePerGram: 10000,
      ));
      expect(result.zakatableWealth, 800000);
      expect(result.isDue, isFalse);
      expect(result.zakatAmount, 0);
    });

    test('debts larger than wealth clamp wealth to 0', () {
      final result = calculateZakat(ZakatInputs(
        cash: 100000,
        debts: 500000,
        goldRatePerGram: 10000,
      ));
      expect(result.zakatableWealth, 0);
      expect(result.isDue, isFalse);
    });

    test('zero gold rate: no threshold, no result', () {
      final result = calculateZakat(ZakatInputs(cash: 5000000));
      expect(result.isRateMissing, isTrue);
      expect(result.nisabThreshold, isNull);
      expect(result.isDue, isFalse);
      expect(result.zakatAmount, 0);
      // Wealth is still reported honestly.
      expect(result.zakatableWealth, 5000000);
    });

    test('zero silver rate on silver basis is also missing', () {
      final result = calculateZakat(ZakatInputs(
        cash: 5000000,
        goldRatePerGram: 10000, // gold rate does not help here
        nisabBasis: NisabBasis.silver,
      ));
      expect(result.isRateMissing, isTrue);
      expect(result.nisabThreshold, isNull);
    });

    test('negative and non-finite inputs are cleaned to 0', () {
      final inputs = ZakatInputs(
        cash: -100,
        goldGrams: double.nan,
        debts: double.infinity,
      );
      expect(inputs.cash, 0);
      expect(inputs.goldGrams, 0);
      expect(inputs.debts, 0);
    });

    test('fromJson tolerates missing and wrong-typed fields', () {
      final inputs = ZakatInputs.fromJson({
        'cash': 1234,
        'goldGrams': 'ten',
        'nisabBasis': 'silver',
      });
      expect(inputs.cash, 1234);
      expect(inputs.goldGrams, 0);
      expect(inputs.nisabBasis, NisabBasis.silver);
      expect(ZakatInputs.fromJson({}).nisabBasis, NisabBasis.gold);
    });
  });

  group('input parsing', () {
    test('empty, commas and decimals', () {
      expect(parseZakatInput(''), 0);
      expect(parseZakatInput('  '), 0);
      expect(parseZakatInput('1,000,000'), 1000000);
      expect(parseZakatInput('87.48'), 87.48);
    });

    test('Urdu digits are accepted', () {
      expect(parseZakatInput('۱۰۰۰'), 1000);
    });

    test('invalid and negative numbers return null', () {
      expect(parseZakatInput('-5'), isNull);
      expect(parseZakatInput('abc'), isNull);
      expect(parseZakatInput('1.2.3'), isNull);
      expect(parseZakatInput('NaN'), isNull);
      expect(parseZakatInput('Infinity'), isNull);
    });
  });

  group('persistence and backup', () {
    test('inputs survive a reload', () async {
      SharedPreferences.setMockInitialValues({});
      final store = ExpenseStore();
      await store.load();
      await store.updateZakatInputs(ZakatInputs(
        cash: 750000,
        goldGrams: 20,
        goldRatePerGram: 9500,
        debts: 50000,
        nisabBasis: NisabBasis.silver,
      ));

      final reloaded = ExpenseStore();
      await reloaded.load();
      expect(reloaded.zakatInputs.cash, 750000);
      expect(reloaded.zakatInputs.goldGrams, 20);
      expect(reloaded.zakatInputs.goldRatePerGram, 9500);
      expect(reloaded.zakatInputs.debts, 50000);
      expect(reloaded.zakatInputs.nisabBasis, NisabBasis.silver);
    });

    test('backup round-trips inputs; v9 imports as empty', () async {
      SharedPreferences.setMockInitialValues({});
      final store = ExpenseStore();
      await store.load();
      await store.updateZakatInputs(ZakatInputs(
        cash: 300000,
        silverRatePerGram: 280,
        nisabBasis: NisabBasis.silver,
      ));
      final json = store.exportBackupJson();
      expect(json, contains('"version":10'));
      expect(json, contains('"zakatInputs"'));

      SharedPreferences.setMockInitialValues({});
      final restored = ExpenseStore();
      await restored.load();
      expect(await restored.importBackupJson(json), isTrue);
      expect(restored.zakatInputs.cash, 300000);
      expect(restored.zakatInputs.silverRatePerGram, 280);
      expect(restored.zakatInputs.nisabBasis, NisabBasis.silver);

      // A v9 backup has no 'zakatInputs' key at all.
      SharedPreferences.setMockInitialValues({});
      final legacy = ExpenseStore();
      await legacy.load();
      await legacy.updateZakatInputs(ZakatInputs(cash: 999));
      expect(
        await legacy.importBackupJson(
          '{"app":"Hisaab Kitaab","version":9,'
          '"expenses":[],"budgets":[]}',
        ),
        isTrue,
      );
      expect(legacy.zakatInputs.cash, 0);
      expect(legacy.zakatInputs.nisabBasis, NisabBasis.gold);
    });
  });

  group('localization', () {
    test('every zakat string exists in English and Urdu', () {
      for (final locale in appLocales) {
        final values = [
          locale.zakatCalculator,
          locale.zakatIntro,
          locale.zakatCash,
          locale.zakatGoldWeight,
          locale.zakatGoldRate,
          locale.zakatSilverWeight,
          locale.zakatSilverRate,
          locale.zakatTradeGoods,
          locale.zakatReceivables,
          locale.zakatDebts,
          locale.zakatNisabBasis,
          locale.zakatGoldNisab,
          locale.zakatSilverNisab,
          locale.zakatWealth,
          locale.zakatNisabThreshold,
          locale.zakatDue,
          locale.zakatBelowNisab,
          locale.zakatAmount,
          locale.zakatEnterGoldRate,
          locale.zakatEnterSilverRate,
          locale.zakatInvalidNumber,
          locale.zakatDisclaimer,
        ];
        for (final value in values) {
          expect(value, isNotEmpty);
          // A missing key would fall back to the key itself.
          expect(value.startsWith('zakat'), isFalse);
        }
        expect(locale.whatsNew, contains('v7.17'));
      }
    });
  });

  group('screen', () {
    Future<ExpenseStore> makeStore() async {
      SharedPreferences.setMockInitialValues({});
      final store = ExpenseStore();
      await store.load();
      return store;
    }

    Future<void> pumpScreen(
      WidgetTester tester,
      ExpenseStore store,
    ) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ChangeNotifierProvider<ExpenseStore>.value(
          value: store,
          child: const MaterialApp(
            home: ZakatCalculatorScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('asks for the gold rate first, then shows the result',
        (tester) async {
      final store = await makeStore();
      await pumpScreen(tester, store);

      expect(find.text('Zakat Calculator'), findsWidgets);
      expect(
        find.text('Enter the gold rate per gram to see your result.'),
        findsOneWidget,
      );
      expect(
        find.textContaining('consult a scholar'),
        findsOneWidget,
      );

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), '1000000'); // cash
      await tester.enterText(fields.at(2), '10000'); // gold rate
      await tester.pumpAndSettle();

      expect(find.text('Zakat is due'), findsOneWidget);
      expect(find.text('Rs. 874,800'), findsOneWidget);
      expect(find.text('Rs. 25,000'), findsOneWidget);
      // Typing persisted the inputs on the device.
      expect(store.zakatInputs.cash, 1000000);
      expect(store.zakatInputs.goldRatePerGram, 10000);
      expect(tester.takeException(), isNull);
    });

    testWidgets('below nisab state and invalid input flag', (tester) async {
      final store = await makeStore();
      await pumpScreen(tester, store);

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), '100000'); // cash
      await tester.enterText(fields.at(2), '10000'); // gold rate
      await tester.pumpAndSettle();
      expect(find.text('Below nisab — no zakat due'), findsOneWidget);
      expect(find.text('Rs. 0'), findsOneWidget);

      await tester.enterText(fields.at(0), '1.2.3');
      await tester.pumpAndSettle();
      expect(find.text('Enter a valid number (0 or more).'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

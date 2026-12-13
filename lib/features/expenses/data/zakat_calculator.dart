// Hisaab Kitaab — Zakat calculation (v7.17), pure Dart.
//
// Zakatable wealth = cash + gold value + silver value +
// trade goods + receivables − debts (never below 0). The
// nisab threshold is the chosen metal's nisab weight times
// the rate the USER entered for that metal — no live price
// is ever fetched or hardcoded. When the chosen metal's
// rate is unset (0), there is no threshold and no result:
// the UI asks for the rate instead of showing a wrong
// answer. Zakat is 2.5% of zakatable wealth when wealth is
// at or above nisab, otherwise 0.

import '../models/zakat_inputs.dart';

/// Gold nisab weight in grams (7.5 tola).
const double goldNisabGrams = 87.48;

/// Silver nisab weight in grams (52.5 tola).
const double silverNisabGrams = 612.36;

/// Zakat rate: 2.5% of zakatable wealth.
const double zakatRate = 0.025;

class ZakatResult {
  /// Cash + metals + trade goods + receivables − debts,
  /// clamped at 0.
  final double zakatableWealth;

  /// Value of the gold owned at the user's rate (Rs.).
  final double goldValue;

  /// Value of the silver owned at the user's rate (Rs.).
  final double silverValue;

  /// Nisab threshold in Rs., or null when the chosen
  /// metal's rate has not been entered yet.
  final double? nisabThreshold;

  /// True when the chosen metal's rate is 0 / unset, so no
  /// honest result can be shown yet.
  final bool isRateMissing;

  /// True when wealth is at or above nisab.
  final bool isDue;

  /// 2.5% of zakatable wealth when due, otherwise 0.
  final double zakatAmount;

  const ZakatResult({
    required this.zakatableWealth,
    required this.goldValue,
    required this.silverValue,
    required this.nisabThreshold,
    required this.isRateMissing,
    required this.isDue,
    required this.zakatAmount,
  });
}

ZakatResult calculateZakat(ZakatInputs inputs) {
  final goldValue = inputs.goldGrams * inputs.goldRatePerGram;
  final silverValue = inputs.silverGrams * inputs.silverRatePerGram;
  final rawWealth = inputs.cash +
      goldValue +
      silverValue +
      inputs.tradeGoods +
      inputs.receivables -
      inputs.debts;
  final wealth = rawWealth > 0 ? rawWealth : 0.0;

  final isGold = inputs.nisabBasis == NisabBasis.gold;
  final rate = isGold ? inputs.goldRatePerGram : inputs.silverRatePerGram;
  if (rate <= 0) {
    return ZakatResult(
      zakatableWealth: wealth,
      goldValue: goldValue,
      silverValue: silverValue,
      nisabThreshold: null,
      isRateMissing: true,
      isDue: false,
      zakatAmount: 0,
    );
  }

  final threshold = (isGold ? goldNisabGrams : silverNisabGrams) * rate;
  final due = wealth >= threshold;
  return ZakatResult(
    zakatableWealth: wealth,
    goldValue: goldValue,
    silverValue: silverValue,
    nisabThreshold: threshold,
    isRateMissing: false,
    isDue: due,
    zakatAmount: due ? wealth * zakatRate : 0,
  );
}

/// Parse one calculator field. Empty text is 0. Commas and
/// spaces are ignored, and Urdu / Arabic-Indic digits
/// (۰۱۲۳۴۵۶۷۸۹) are accepted alongside Latin digits, so the
/// fields work the same in Urdu mode. Returns null for
/// anything that is not a valid non-negative number, so the
/// UI can flag it instead of guessing.
double? parseZakatInput(String text) {
  var cleaned = text.trim().replaceAll(',', '').replaceAll(' ', '');
  if (cleaned.isEmpty) return 0;
  const urduDigits = '۰۱۲۳۴۵۶۷۸۹';
  const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  final buffer = StringBuffer();
  for (final rune in cleaned.runes) {
    final char = String.fromCharCode(rune);
    final urduIndex = urduDigits.indexOf(char);
    final arabicIndex = arabicDigits.indexOf(char);
    if (urduIndex >= 0) {
      buffer.write(urduIndex);
    } else if (arabicIndex >= 0) {
      buffer.write(arabicIndex);
    } else {
      buffer.write(char);
    }
  }
  cleaned = buffer.toString();
  final value = double.tryParse(cleaned);
  if (value == null || !value.isFinite || value < 0) return null;
  return value;
}

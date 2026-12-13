// Hisaab Kitaab — Zakat Calculator inputs (v7.17).
//
// Everything the user types into the Zakat Calculator, kept
// as plain numbers so the calculation stays pure Dart and
// testable. Gold and silver rates are entered by the user —
// the app never invents or hardcodes a live metal price, so
// both rates default to 0 (unset). Negative, NaN or infinite
// values are cleaned to 0 at construction, so a bad value can
// never reach the calculation or storage.

/// Which metal's nisab the threshold is measured against.
enum NisabBasis { gold, silver }

class ZakatInputs {
  /// Cash in hand and in bank accounts (Rs.).
  final double cash;

  /// Gold owned, in grams.
  final double goldGrams;

  /// User-entered gold rate, Rs. per gram (0 = not entered).
  final double goldRatePerGram;

  /// Silver owned, in grams.
  final double silverGrams;

  /// User-entered silver rate, Rs. per gram (0 = not entered).
  final double silverRatePerGram;

  /// Value of business / trade goods (Rs.).
  final double tradeGoods;

  /// Money owed TO the user — receivables (Rs.).
  final double receivables;

  /// Debts owed BY the user (Rs.), subtracted from wealth.
  final double debts;

  /// Gold nisab (87.48 g) or silver nisab (612.36 g).
  final NisabBasis nisabBasis;

  ZakatInputs({
    double cash = 0,
    double goldGrams = 0,
    double goldRatePerGram = 0,
    double silverGrams = 0,
    double silverRatePerGram = 0,
    double tradeGoods = 0,
    double receivables = 0,
    double debts = 0,
    this.nisabBasis = NisabBasis.gold,
  })  : cash = clean(cash),
        goldGrams = clean(goldGrams),
        goldRatePerGram = clean(goldRatePerGram),
        silverGrams = clean(silverGrams),
        silverRatePerGram = clean(silverRatePerGram),
        tradeGoods = clean(tradeGoods),
        receivables = clean(receivables),
        debts = clean(debts);

  /// Negative, NaN and infinite values become 0.
  static double clean(double value) => value.isFinite && value > 0 ? value : 0;

  ZakatInputs copyWith({
    double? cash,
    double? goldGrams,
    double? goldRatePerGram,
    double? silverGrams,
    double? silverRatePerGram,
    double? tradeGoods,
    double? receivables,
    double? debts,
    NisabBasis? nisabBasis,
  }) =>
      ZakatInputs(
        cash: cash ?? this.cash,
        goldGrams: goldGrams ?? this.goldGrams,
        goldRatePerGram: goldRatePerGram ?? this.goldRatePerGram,
        silverGrams: silverGrams ?? this.silverGrams,
        silverRatePerGram: silverRatePerGram ?? this.silverRatePerGram,
        tradeGoods: tradeGoods ?? this.tradeGoods,
        receivables: receivables ?? this.receivables,
        debts: debts ?? this.debts,
        nisabBasis: nisabBasis ?? this.nisabBasis,
      );

  Map<String, dynamic> toJson() => {
        'cash': cash,
        'goldGrams': goldGrams,
        'goldRatePerGram': goldRatePerGram,
        'silverGrams': silverGrams,
        'silverRatePerGram': silverRatePerGram,
        'tradeGoods': tradeGoods,
        'receivables': receivables,
        'debts': debts,
        'nisabBasis': nisabBasis.name,
      };

  /// Tolerant reader: missing or wrongly-typed fields load as
  /// 0 / gold basis, so old or partial data never crashes.
  factory ZakatInputs.fromJson(Map<String, dynamic> json) {
    double read(String key) {
      final value = json[key];
      return value is num ? clean(value.toDouble()) : 0;
    }

    return ZakatInputs(
      cash: read('cash'),
      goldGrams: read('goldGrams'),
      goldRatePerGram: read('goldRatePerGram'),
      silverGrams: read('silverGrams'),
      silverRatePerGram: read('silverRatePerGram'),
      tradeGoods: read('tradeGoods'),
      receivables: read('receivables'),
      debts: read('debts'),
      nisabBasis: json['nisabBasis'] == NisabBasis.silver.name
          ? NisabBasis.silver
          : NisabBasis.gold,
    );
  }
}

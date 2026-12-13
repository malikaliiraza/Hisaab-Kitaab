// Hisaab Kitaab — Zakat Calculator (v7.17).
//
// Cash, gold, silver, trade goods, receivables and debts
// against the gold (87.48 g) or silver (612.36 g) nisab.
// Gold and silver rates are typed in by the user — the app
// never fetches or hardcodes a live price, and until the
// chosen metal's rate is entered the result card asks for
// it instead of showing a wrong answer. Inputs (and the
// nisab choice) are saved on the device as they change, so
// they are still here on the next visit. Invalid or
// negative numbers are flagged under their field and count
// as 0 — nothing crashes. Amounts follow the app rule:
// Rs. in English, روپے in Urdu, via store.formatAmount.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/amount_row.dart';
import '../../../core/theme.dart';
import '../data/expense_store.dart';
import '../data/zakat_calculator.dart';
import '../models/zakat_inputs.dart';

class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});

  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  final _cash = TextEditingController();
  final _goldGrams = TextEditingController();
  final _goldRate = TextEditingController();
  final _silverGrams = TextEditingController();
  final _silverRate = TextEditingController();
  final _tradeGoods = TextEditingController();
  final _receivables = TextEditingController();
  final _debts = TextEditingController();

  NisabBasis _basis = NisabBasis.gold;
  bool _loaded = false;

  List<TextEditingController> get _controllers => [
        _cash,
        _goldGrams,
        _goldRate,
        _silverGrams,
        _silverRate,
        _tradeGoods,
        _receivables,
        _debts,
      ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    // Prefill from the saved inputs (all empty on first use).
    final saved = context.read<ExpenseStore>().zakatInputs;
    _basis = saved.nisabBasis;
    _cash.text = _format(saved.cash);
    _goldGrams.text = _format(saved.goldGrams);
    _goldRate.text = _format(saved.goldRatePerGram);
    _silverGrams.text = _format(saved.silverGrams);
    _silverRate.text = _format(saved.silverRatePerGram);
    _tradeGoods.text = _format(saved.tradeGoods);
    _receivables.text = _format(saved.receivables);
    _debts.text = _format(saved.debts);
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// 0 shows as an empty field; whole numbers without a
  /// trailing ".0".
  static String _format(double value) {
    if (value <= 0) return '';
    return value == value.truncateToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  double _value(TextEditingController controller) =>
      parseZakatInput(controller.text) ?? 0;

  bool _isInvalid(TextEditingController controller) =>
      controller.text.trim().isNotEmpty &&
      parseZakatInput(controller.text) == null;

  ZakatInputs get _inputs => ZakatInputs(
        cash: _value(_cash),
        goldGrams: _value(_goldGrams),
        goldRatePerGram: _value(_goldRate),
        silverGrams: _value(_silverGrams),
        silverRatePerGram: _value(_silverRate),
        tradeGoods: _value(_tradeGoods),
        receivables: _value(_receivables),
        debts: _value(_debts),
        nisabBasis: _basis,
      );

  void _onChanged() {
    setState(() {});
    // Persist as the user types (invalid fields save as 0).
    context.read<ExpenseStore>().updateZakatInputs(_inputs);
  }

  Widget _field(
    ExpenseStore store,
    TextEditingController controller,
    String label,
  ) {
    final strings = store.strings;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            RegExp(r'[0-9۰-۹٠-٩.,]'),
          ),
        ],
        decoration: InputDecoration(
          labelText: label,
          errorText: _isInvalid(controller) ? strings.zakatInvalidNumber : null,
        ),
        onChanged: (_) => _onChanged(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ExpenseStore>();
    final strings = store.strings;
    final result = calculateZakat(_inputs);
    final accent = CashWiseTheme.accentFor(context);

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: CashWiseTheme.headerDecorationOf(context),
        ),
        title: Text(strings.zakatCalculator),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    strings.zakatIntro,
                    style: TextStyle(
                      color: CashWiseTheme.secondaryTextFor(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _field(store, _cash, strings.zakatCash),
                          _field(store, _goldGrams, strings.zakatGoldWeight),
                          _field(store, _goldRate, strings.zakatGoldRate),
                          _field(
                              store, _silverGrams, strings.zakatSilverWeight),
                          _field(store, _silverRate, strings.zakatSilverRate),
                          _field(store, _tradeGoods, strings.zakatTradeGoods),
                          _field(store, _receivables, strings.zakatReceivables),
                          _field(store, _debts, strings.zakatDebts),
                          const SizedBox(height: 4),
                          Text(
                            strings.zakatNisabBasis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SegmentedButton<NisabBasis>(
                            segments: [
                              ButtonSegment(
                                value: NisabBasis.gold,
                                label: Text(
                                  strings.zakatGoldNisab,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              ButtonSegment(
                                value: NisabBasis.silver,
                                label: Text(
                                  strings.zakatSilverNisab,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                            selected: {_basis},
                            onSelectionChanged: (selection) {
                              _basis = selection.first;
                              _onChanged();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AmountRow(
                            label: strings.zakatWealth,
                            amount: store.formatAmount(
                              result.zakatableWealth,
                            ),
                            bold: true,
                          ),
                          if (result.isRateMissing) ...[
                            const SizedBox(height: 8),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 20,
                                  color: accent,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _basis == NisabBasis.gold
                                        ? strings.zakatEnterGoldRate
                                        : strings.zakatEnterSilverRate,
                                  ),
                                ),
                              ],
                            ),
                          ] else ...[
                            AmountRow(
                              label: strings.zakatNisabThreshold,
                              amount: store.formatAmount(
                                result.nisabThreshold ?? 0,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              result.isDue
                                  ? strings.zakatDue
                                  : strings.zakatBelowNisab,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: result.isDue
                                    ? CashWiseTheme.success
                                    : CashWiseTheme.secondaryTextFor(context),
                              ),
                            ),
                            AmountRow(
                              label: strings.zakatAmount,
                              amount: store.formatAmount(
                                result.zakatAmount,
                              ),
                              bold: true,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    strings.zakatDisclaimer,
                    style: TextStyle(
                      fontSize: 13,
                      color: CashWiseTheme.secondaryTextFor(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

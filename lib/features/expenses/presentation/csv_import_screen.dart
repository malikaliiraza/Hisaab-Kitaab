// Hisaab Kitaab — import expenses from a CSV file (v7.15).
//
// The matching half of the CSV export: pick a CSV file
// exported by Hisaab Kitaab (or a spreadsheet saved in the
// same columns), see a preview of what will be imported and
// every row that will be skipped and why, then import. Each
// row goes to the budget named in the file, or to this budget
// when the name is blank. Rows already in the app are skipped
// as already imported, never duplicated.

import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/gradient_button.dart';
import '../../../core/localization.dart';
import '../../../core/theme.dart';
import '../data/csv_import.dart';
import '../data/expense_store.dart';

class CsvImportScreen extends StatefulWidget {
  final String budgetId;
  const CsvImportScreen({super.key, required this.budgetId});

  @override
  State<CsvImportScreen> createState() => _CsvImportScreenState();
}

class _CsvImportScreenState extends State<CsvImportScreen> {
  CsvImportResult? _result;
  String? _fileName;
  bool _importing = false;

  Future<void> _pickFile() async {
    final store = context.read<ExpenseStore>();
    final strings = store.strings;
    final picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );
    if (picked.isEmpty) return;
    // readAsBytes works on web and on mobile alike (web
    // keeps the bytes in memory; mobile reads the file).
    final bytes = await picked.single.readAsBytes();
    if (!mounted) return;
    String text;
    try {
      text = utf8.decode(bytes);
    } on FormatException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.csvCouldNotRead)),
      );
      return;
    }
    final result = parseCsvImport(
      text,
      knownCategories: store.allCategories,
      budgetIdsByName: {
        for (final b in store.budgets)
          store.budgetDisplayName(b).toLowerCase(): b.id,
      },
      fallbackBudgetId: widget.budgetId,
      existingKeys:
          store.allExpenses.map(csvExpenseKey).toSet(),
    );
    setState(() {
      _result = result;
      _fileName = picked.single.name;
    });
  }

  Future<void> _import() async {
    final result = _result;
    if (result == null || result.expenses.isEmpty) return;
    setState(() => _importing = true);
    final store = context.read<ExpenseStore>();
    final strings = store.strings;
    final count = await store.importExpenses(result.expenses);
    if (!mounted) return;
    setState(() => _importing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(strings.csvImported(count))),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ExpenseStore>();
    final strings = store.strings;
    final result = _result;

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: CashWiseTheme.headerDecorationOf(context),
        ),
        title: Text(strings.csvImportTitle),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.file_upload_outlined,
                            size: 28,
                            color: CashWiseTheme.accentFor(context),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(strings.csvImportInfo),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (result == null)
                    GradientButton(
                      label: strings.chooseCsvFile,
                      onPressed:
                          _importing ? null : () => _pickFile(),
                    )
                  else ...[
                    if (_fileName != null) ...[
                      Text(
                        _fileName!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (!result.validHeader)
                      Text(
                        strings.csvNotACsv,
                        style: const TextStyle(
                          color: CashWiseTheme.danger,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    else
                      CsvImportPreview(
                        result: result,
                        strings: strings,
                      ),
                    const SizedBox(height: 20),
                    if (result.validHeader &&
                        result.expenses.isNotEmpty)
                      GradientButton(
                        label: strings
                            .csvImportButton(result.expenses.length),
                        onPressed:
                            _importing ? null : () => _import(),
                      ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed:
                          _importing ? null : () => _pickFile(),
                      child: Text(strings.csvChooseDifferent),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The preview of a parsed CSV file: how many expenses are
/// ready to import, the first ten rows, and every skipped
/// row with its line number and why.
class CsvImportPreview extends StatelessWidget {
  final CsvImportResult result;
  final AppLocale strings;

  const CsvImportPreview({
    super.key,
    required this.result,
    required this.strings,
  });

  /// "Rs. 1,500" — whole amounts without decimals, anything
  /// else as-is.
  String _amountText(double amount) {
    final text = amount == amount.truncateToDouble()
        ? amount.toStringAsFixed(0)
        : amount.toString();
    return 'Rs. $text';
  }

  String _reasonLabel(CsvSkipReason reason) {
    switch (reason) {
      case CsvSkipReason.wrongColumns:
        return strings.csvSkipWrongColumns;
      case CsvSkipReason.emptyTitle:
        return strings.csvSkipEmptyTitle;
      case CsvSkipReason.badDate:
        return strings.csvSkipBadDate;
      case CsvSkipReason.badAmount:
        return strings.csvSkipBadAmount;
      case CsvSkipReason.unknownCategory:
        return strings.csvSkipUnknownCategory;
      case CsvSkipReason.alreadyImported:
        return strings.csvSkipAlreadyImported;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark ? Colors.grey[400]! : Colors.grey[600]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (result.expenses.isEmpty)
          Text(
            strings.csvNoRows,
            style: const TextStyle(fontWeight: FontWeight.bold),
          )
        else ...[
          Text(
            strings.csvReadyToImport(result.expenses.length),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  for (final e in result.expenses.take(10))
                    ListTile(
                      dense: true,
                      title: Text(e.title),
                      subtitle: Text(
                        '${e.date.year}-${e.date.month.toString().padLeft(2, '0')}-${e.date.day.toString().padLeft(2, '0')} • ${e.category}',
                      ),
                      trailing: Text(
                        _amountText(e.amountPkr),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
        if (result.skipped.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            strings.csvSkippedRows(result.skipped.length),
            style: const TextStyle(
              color: CashWiseTheme.danger,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          for (final skip in result.skipped)
            Text(
              'Line ${skip.line}: ${_reasonLabel(skip.reason)}',
              style: TextStyle(color: secondary),
            ),
        ],
      ],
    );
  }
}

// Hisaab Kitaab — CSV expense import (v7.15).
//
// Pure Dart: parse a CSV file exported by Hisaab Kitaab
// (see ExpenseStore.exportExpensesCsvFor) back into expenses.
// The header must match the export exactly; every row that
// cannot be read cleanly is skipped with its line number and
// a reason, so the preview can show the user what was left
// out and why — nothing is silently dropped or guessed.

import '../models/expense.dart';

/// Why one CSV row was skipped.
enum CsvSkipReason {
  wrongColumns,
  emptyTitle,
  badDate,
  badAmount,
  unknownCategory,
  alreadyImported,
}

/// One skipped row: its 1-based file line and why.
class CsvImportSkip {
  final int line;
  final CsvSkipReason reason;
  const CsvImportSkip(this.line, this.reason);
}

/// The result of parsing a CSV import file.
class CsvImportResult {
  final List<Expense> expenses;
  final List<CsvImportSkip> skipped;
  final bool validHeader;
  const CsvImportResult({
    required this.expenses,
    required this.skipped,
    required this.validHeader,
  });
}

/// The duplicate key for one expense: title, amount, date,
/// category and budget, all lower-cased where text — so the
/// same expense imported twice is recognised as the same row.
String csvExpenseKey(Expense e) {
  final date =
      '${e.date.year}-${e.date.month.toString().padLeft(2, '0')}-${e.date.day.toString().padLeft(2, '0')}';
  return '${e.title.toLowerCase()}|${e.amountPkr}|$date|${e.category}|${e.budgetId}';
}

/// The exact header the export writes (v7.12, with Note).
const String csvImportHeader =
    'Date,Title,Category,Budget,Amount (Rs.),Note';

/// Split one CSV line into fields, honouring double-quoted
/// fields: a quote inside a quoted field is written as "".
List<String> _parseCsvLine(String line) {
  final fields = <String>[];
  final current = StringBuffer();
  var inQuotes = false;
  for (var i = 0; i < line.length; i++) {
    final c = line[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < line.length && line[i + 1] == '"') {
          current.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        current.write(c);
      }
    } else if (c == '"') {
      inQuotes = true;
    } else if (c == ',') {
      fields.add(current.toString());
      current.clear();
    } else {
      current.write(c);
    }
  }
  fields.add(current.toString());
  return fields;
}

/// A date that is really a date: yyyy-MM-dd, and it must
/// round-trip through DateTime, so 2026-02-30 is rejected
/// (DateTime would silently roll it to 2 March).
bool _isValidDate(String text, DateTime parsed) {
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(text)) return false;
  final rebuilt =
      '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}-${parsed.day.toString().padLeft(2, '0')}';
  return rebuilt == text;
}

/// Parse [csvText] into expenses. [knownCategories] is the
/// store's category list (built-ins first, then the user's
/// own); [budgetIdsByName] maps a lower-cased budget display
/// name to its id, and [fallbackBudgetId] is the budget used
/// when the row names no budget or an unknown one.
/// [existingKeys] holds the duplicate keys of expenses the
/// store already has — those rows are skipped as already
/// imported, as are duplicates inside this file itself.
CsvImportResult parseCsvImport(
  String csvText, {
  required List<String> knownCategories,
  required Map<String, String> budgetIdsByName,
  required String fallbackBudgetId,
  Set<String> existingKeys = const {},
}) {
  // Split on \n, strip a trailing \r (CRLF files), skip
  // blank lines. Line numbers are 1-based file lines.
  final rawLines = csvText.split('\n');
  final lines = <({int number, String text})>[];
  for (var i = 0; i < rawLines.length; i++) {
    var text = rawLines[i];
    if (text.endsWith('\r')) text = text.substring(0, text.length - 1);
    if (text.trim().isEmpty) continue;
    lines.add((number: i + 1, text: text));
  }
  if (lines.isEmpty || lines.first.text.trim() != csvImportHeader) {
    return const CsvImportResult(
      expenses: [],
      skipped: [],
      validHeader: false,
    );
  }
  final expenses = <Expense>[];
  final skipped = <CsvImportSkip>[];
  final seenKeys = <String>{};
  final stamp = DateTime.now().millisecondsSinceEpoch;
  final categoriesByLower = {
    for (final c in knownCategories) c.toLowerCase(): c,
  };
  var rowIndex = 0;
  for (final line in lines.skip(1)) {
    final fields = _parseCsvLine(line.text);
    if (fields.length != 6) {
      skipped.add(CsvImportSkip(line.number, CsvSkipReason.wrongColumns));
      continue;
    }
    final dateText = fields[0].trim();
    final title = fields[1].trim();
    final categoryText = fields[2].trim();
    final budgetText = fields[3].trim();
    final amountText = fields[4].trim();
    final note = fields[5];
    if (title.isEmpty) {
      skipped.add(CsvImportSkip(line.number, CsvSkipReason.emptyTitle));
      continue;
    }
    final date = DateTime.tryParse(dateText);
    if (date == null || !_isValidDate(dateText, date)) {
      skipped.add(CsvImportSkip(line.number, CsvSkipReason.badDate));
      continue;
    }
    final amount = double.tryParse(amountText);
    if (amount == null || !amount.isFinite || amount <= 0) {
      skipped.add(CsvImportSkip(line.number, CsvSkipReason.badAmount));
      continue;
    }
    final category = categoriesByLower[categoryText.toLowerCase()];
    if (category == null) {
      skipped.add(
          CsvImportSkip(line.number, CsvSkipReason.unknownCategory));
      continue;
    }
    final budgetId = budgetText.isEmpty
        ? fallbackBudgetId
        : budgetIdsByName[budgetText.toLowerCase()] ?? fallbackBudgetId;
    final expense = Expense(
      id: 'csv-$stamp-$rowIndex',
      title: title,
      amountPkr: amount,
      category: category,
      date: date,
      budgetId: budgetId,
      note: note,
    );
    rowIndex++;
    final key = csvExpenseKey(expense);
    if (existingKeys.contains(key) || seenKeys.contains(key)) {
      skipped.add(
          CsvImportSkip(line.number, CsvSkipReason.alreadyImported));
      continue;
    }
    seenKeys.add(key);
    expenses.add(expense);
  }
  return CsvImportResult(
    expenses: expenses,
    skipped: skipped,
    validHeader: true,
  );
}

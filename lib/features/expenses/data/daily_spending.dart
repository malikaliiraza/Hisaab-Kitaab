// Hisaab Kitaab — daily spending for one month (v7.13).
//
// Pure Dart: no widgets, no store — every function takes the
// expenses it should read, so tests can fix the dates. The
// screens pass the scoped (per-budget) expenses; the helper
// never sees another budget's money.

import '../models/expense.dart';

/// One day's total spend.
class DailyTotal {
  /// Day of the month, 1..daysInMonth.
  final int day;
  final double total;

  const DailyTotal({required this.day, required this.total});
}

/// One entry per day of [now]'s month, oldest first — days with
/// no expenses total 0, so the chart always has as many bars as
/// the month has days (28–31). [now] exists so tests can fix
/// the month; the screens always pass "now".
List<DailyTotal> daysInMonthTotals(
  List<Expense> expenses, {
  DateTime? now,
}) {
  final ref = now ?? DateTime.now();
  // DateTime normalises month overflow, so day 0 of next month
  // is the last day of this month — 28, 29, 30 or 31.
  final daysInMonth = DateTime(ref.year, ref.month + 1, 0).day;
  final totals = List<double>.filled(daysInMonth, 0.0);
  for (final e in expenses) {
    if (e.date.year == ref.year && e.date.month == ref.month) {
      totals[e.date.day - 1] += e.amountPkr;
    }
  }
  return [
    for (var i = 0; i < daysInMonth; i++)
      DailyTotal(day: i + 1, total: totals[i]),
  ];
}

/// The highest-spend day of the month, or null when nothing was
/// spent. A tie goes to the earliest day.
DailyTotal? busiestDay(List<Expense> expenses, {DateTime? now}) {
  final totals = daysInMonthTotals(expenses, now: now);
  DailyTotal? best;
  for (final t in totals) {
    if (t.total > 0 && (best == null || t.total > best.total)) {
      best = t;
    }
  }
  return best;
}

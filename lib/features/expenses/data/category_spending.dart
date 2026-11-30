// Hisaab Kitaab — category caps at a glance (v7.14).
//
// Pure Dart: one category's spend this month against its
// monthly cap (v7.6). The screens pass the scoped (per-budget)
// expenses and that budget's caps; the helper never sees
// another budget's money.

import '../models/category_cap.dart';
import '../models/expense.dart';

/// This month's spend for one category, against its cap.
class CategoryCapStatus {
  /// English category key ('Food', 'Transport', ...).
  final String category;

  /// What the category cost this month.
  final double spent;

  /// The monthly cap, or null when the category has none
  /// (unlimited).
  final double? cap;

  const CategoryCapStatus({
    required this.category,
    required this.spent,
    required this.cap,
  });

  /// True when a real cap exists (a cap of 0 or less counts
  /// as no cap — the store removes those).
  bool get hasCap => cap != null && cap! > 0;

  /// Spent as a fraction of the cap (1.0 = exactly at the
  /// cap, over 1.0 = over it), or null when there is no cap.
  double? get percentUsed => hasCap ? spent / cap! : null;

  /// True when this month's spend passed the cap.
  bool get isOverCap => hasCap && spent > cap!;

  /// How much the spend passed the cap by (0 when not over).
  double get overBy => isOverCap ? spent - cap! : 0;
}

/// This month's status for every category that spent money
/// or has a cap — biggest spend first, ties alphabetical so
/// the order is stable. Categories with no spending and no
/// cap are left out: there is nothing to show for them.
/// [now] exists so tests can fix the month; the screens
/// always pass "now".
List<CategoryCapStatus> categoryCapStatuses(
  List<Expense> expenses,
  List<CategoryCap> caps, {
  DateTime? now,
}) {
  final ref = now ?? DateTime.now();
  final spent = <String, double>{};
  for (final e in expenses) {
    if (e.date.year == ref.year && e.date.month == ref.month) {
      spent[e.category] = (spent[e.category] ?? 0) + e.amountPkr;
    }
  }
  final capByCategory = <String, double>{};
  for (final c in caps) {
    if (c.amount > 0) capByCategory[c.category] = c.amount;
  }
  final categories = {...spent.keys, ...capByCategory.keys};
  final result = categories
      .map((category) => CategoryCapStatus(
            category: category,
            spent: spent[category] ?? 0,
            cap: capByCategory[category],
          ))
      .toList();
  result.sort((a, b) {
    final bySpent = b.spent.compareTo(a.spent);
    return bySpent != 0 ? bySpent : a.category.compareTo(b.category);
  });
  return result;
}

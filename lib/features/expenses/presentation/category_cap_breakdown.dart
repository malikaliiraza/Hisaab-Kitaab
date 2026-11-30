// Hisaab Kitaab — category caps at a glance (v7.14).
//
// One row per category that spent money this month or has
// a monthly cap (v7.6): what it cost, the cap, and a
// progress bar — red once the cap is passed, orange from
// 80% up. Totals come from the scoped (per-budget) expenses
// and caps the caller passes in, so a budget's own Details
// page shows only that budget.

import 'package:flutter/material.dart';

import '../../../core/theme.dart';
import '../data/category_spending.dart';
import '../data/expense_store.dart';
import '../models/category_cap.dart';
import '../models/expense.dart';
import 'category_chart.dart';

class CategoryCapBreakdownCard extends StatelessWidget {
  final ExpenseStore store;

  /// The expenses to read (scoped per budget by the caller).
  final List<Expense> expenses;

  /// This budget's caps (scoped per budget by the caller).
  final List<CategoryCap> caps;

  const CategoryCapBreakdownCard({
    super.key,
    required this.store,
    required this.expenses,
    required this.caps,
  });

  @override
  Widget build(BuildContext context) {
    final strings = store.strings;
    final statuses = categoryCapStatuses(expenses, caps);
    final secondary = CashWiseTheme.secondaryTextFor(context);

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              strings.capsThisMonth,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (statuses.isEmpty)
              Text(
                strings.noExpenses,
                style: TextStyle(color: secondary),
              )
            else
              ...statuses.map((status) {
                final percent = status.percentUsed;
                final barColor = status.isOverCap
                    ? Colors.red
                    : (percent ?? 0) >= 0.8
                        ? Colors.orange
                        : CashWiseTheme.accentFor(context);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: categoryChartColors[status.category] ??
                                  CashWiseTheme.secondaryText,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              strings.categoryName(status.category),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            store.formatAmount(status.spent),
                            maxLines: 1,
                            softWrap: false,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (status.hasCap)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: (percent ?? 0).clamp(0.0, 1.0),
                            minHeight: 6,
                            color: barColor,
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              status.hasCap
                                  ? '${strings.monthlyCap}: '
                                      '${store.formatAmount(status.cap!)}'
                                  : strings.noCapSet,
                              style: TextStyle(
                                fontSize: 12,
                                color: secondary,
                              ),
                            ),
                          ),
                          if (status.isOverCap)
                            Text(
                              strings.overCapBy(
                                store.formatAmount(status.overBy),
                              ),
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

// CashWise AI — one icon + one colour per category, shared by the
// home list, the detail page and the statistics page, so a category
// always looks the same everywhere in the app.

import 'package:flutter/material.dart';

IconData categoryIcon(String category) {
  switch (category) {
    case 'Food':
      return Icons.restaurant;
    case 'Transport':
      return Icons.directions_car;
    case 'Bills':
      return Icons.receipt_long;
    case 'Shopping':
      return Icons.shopping_bag;
    case 'Health':
      return Icons.favorite;
    case 'Education':
      return Icons.school;
    default:
      return Icons.category;
  }
}

/// One fixed warm colour per category, shared by the home list,
/// the detail page, the statistics page and the pie chart. Muted
/// warm tones only — burnt sienna, bronze, amber, terracotta,
/// deep red, dark brass, warm stone — so they read on the warm
/// cream page and on dark espresso, and white pie-slice labels
/// stay readable on every slice. (v7.16: the old teal/sky/violet/
/// pink/indigo set is gone with Theme 4.)
Color categoryColor(String category) {
  switch (category) {
    case 'Food':
      return const Color(0xFF9A3412);
    case 'Transport':
      return const Color(0xFF7C5A3A);
    case 'Bills':
      return const Color(0xFF92400E);
    case 'Shopping':
      return const Color(0xFF9C4A2F);
    case 'Health':
      return const Color(0xFF991B1B);
    case 'Education':
      return const Color(0xFF6B4E2A);
    default:
      return const Color(0xFF57534E);
  }
}

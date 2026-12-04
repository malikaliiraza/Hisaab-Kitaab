// CashWise AI — theme slider (v5.1).
//
// A small, coloured sliding switch between Light and Dark, in the
// same compact 32px style as the language slider: one pill that
// glides from one side to the other when tapped, with a sun/moon
// icon and normal-weight text. Lives in the drawer.
// The slider follows the selected theme too: light track in light
// mode, dark track in dark mode (v5.1).

import 'package:flutter/material.dart';

import '../../../core/theme.dart';
import '../data/expense_store.dart';

class ThemeSlider extends StatelessWidget {
  final ExpenseStore store;

  const ThemeSlider({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final isDark = store.isDarkMode;
    final strings = store.strings;
    // Inactive side follows the theme, so it reads in both modes.
    final inactiveColor =
        isDark ? CashWiseTheme.taupeLight : CashWiseTheme.taupe;

    Widget option(bool dark, String label, IconData icon, bool active) {
      return Expanded(
        child: InkWell(
          onTap: () {
            if (store.isDarkMode != dark) {
              store.setDarkMode(dark);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 14,
                  color: active
                      ? CashWiseTheme.primaryButtonFg(context)
                      : inactiveColor,
                ),
                const SizedBox(width: 4),
                Text(
                  label,
                  style: TextStyle(
                    color: active
                        ? CashWiseTheme.primaryButtonFg(context)
                        : inactiveColor,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: 32,
      decoration: BoxDecoration(
        // Track follows the selected theme: subtle cream in
        // light mode, warm espresso in dark mode.
        color: isDark ? CashWiseTheme.espressoCard : CashWiseTheme.creamDeep,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1,
              child: Container(
                decoration: BoxDecoration(
                  // Flat camel pill in both themes — no gradient,
                  // no shadow.
                  color: CashWiseTheme.primaryButtonBg(context),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          Row(
            children: [
              option(false, strings.light, Icons.light_mode, !isDark),
              option(true, strings.dark, Icons.dark_mode, isDark),
            ],
          ),
        ],
      ),
    );
  }
}

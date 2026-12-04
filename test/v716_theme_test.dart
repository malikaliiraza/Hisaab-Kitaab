// Hisaab Kitaab v7.16 — theme regression test (Interim warm
// cream/bronze theme).
//
// Locks the palette and the absence of the old Deep Midnight Teal
// theme anywhere in it. These are pure constants, so the test is
// deterministic.
//
// Deliberately NOT asserted here: CashWiseTheme.light/dark
// (card elevation, Playfair headings). Touching those ThemeData
// objects builds GoogleFonts text styles, and google_fonts tries
// to fetch Inter/Playfair from fonts.gstatic.com — the fetch fails
// offline in tests and fails the test on the network error (the
// app itself relies on runtime fetching, as it has since v4 with
// Inter). The flat blended cards and serif headings were verified
// by the golden render in the v7.16 visual check (login + home in
// light and dark, welcome transition).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cashwise_ai/core/theme.dart';

void main() {
  // The old Theme 4 teal values — none of them may appear again.
  const tealHexes = <int>{
    0xFF0C4444,
    0xFF0F766E,
    0xFF14B8A6,
    0xFF5EEAD4,
    0xFF072E2E,
    0xFF155E5E,
    0xFFE3EDE8,
  };

  const palette = <Color>[
    CashWiseTheme.cream,
    CashWiseTheme.creamDeep,
    CashWiseTheme.creamBorder,
    CashWiseTheme.espresso,
    CashWiseTheme.taupe,
    CashWiseTheme.camel,
    CashWiseTheme.bronze,
    CashWiseTheme.espressoDark,
    CashWiseTheme.espressoCard,
    CashWiseTheme.espressoBorder,
    CashWiseTheme.creamText,
    CashWiseTheme.taupeLight,
    CashWiseTheme.camelSoft,
    CashWiseTheme.bronzeLight,
  ];

  test('v7.16 palette matches the Interim spec', () {
    expect(CashWiseTheme.cream, const Color(0xFFEDE6D6));
    expect(CashWiseTheme.creamDeep, const Color(0xFFE3D9C6));
    expect(CashWiseTheme.creamBorder, const Color(0xFFD8CDB8));
    expect(CashWiseTheme.espresso, const Color(0xFF2B2118));
    expect(CashWiseTheme.taupe, const Color(0xFF7A6E5F));
    expect(CashWiseTheme.camel, const Color(0xFFB98A5E));
    expect(CashWiseTheme.bronze, const Color(0xFFA67C52));
    expect(CashWiseTheme.espressoDark, const Color(0xFF241B12));
    expect(CashWiseTheme.espressoCard, const Color(0xFF2B2118));
    expect(CashWiseTheme.espressoBorder, const Color(0xFF4A3B2A));
    expect(CashWiseTheme.creamText, const Color(0xFFEFE7D8));
    expect(CashWiseTheme.taupeLight, const Color(0xFFB9A98F));
    expect(CashWiseTheme.camelSoft, const Color(0xFFD2A679));
    expect(CashWiseTheme.bronzeLight, const Color(0xFFC08A5A));
  });

  test('v7.16 palette holds no teal anywhere', () {
    for (final colour in palette) {
      expect(
        tealHexes.contains(colour.toARGB32()),
        isFalse,
        reason: '$colour is a teal remnant',
      );
    }
  });
}

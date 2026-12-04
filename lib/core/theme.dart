import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Hisaab Kitaab theme (v7.16): warm cream + bronze "Interim" —
/// the palette of the warm cream interior the user pointed at.
/// Light mode is warm cream #EDE6D6 with dark espresso-brown
/// text; dark mode is warm dark espresso #241B12 with warm cream
/// text. The accent is camel/tan with bronze, never teal, never
/// blue, never black-blue. Cards blend into the page — same colour
/// as the page, elevation 0, no shadow, no glow — separated only
/// by a thin warm border and generous spacing. Text is always
/// dark brown on cream or cream on dark brown, never tone-on-tone.
/// Headings are elegant serif (Playfair Display); body stays
/// Inter for readability.
///
/// v7.16 replaces Theme 4 (Deep Midnight Teal #0C4444 + Soft
/// Pearl) completely. The old teal/gold member names are gone too:
/// every colour constant now says what it is (camel, bronze,
/// cream, espresso, taupe), so no teal colour survives in the UI —
/// only this comment records what Theme 4 used to be.
class CashWiseTheme {
  // ---- Light palette: warm cream ----
  /// Warm cream — the app's page background (light).
  static const Color cream = Color(0xFFEDE6D6);

  /// Subtle surface — a hair deeper than the page: card tints,
  /// sub-action buttons, input fills, slider tracks.
  static const Color creamDeep = Color(0xFFE3D9C6);

  /// Thin warm border on cream.
  static const Color creamBorder = Color(0xFFD8CDB8);

  /// Dark espresso brown — main text on cream.
  static const Color espresso = Color(0xFF2B2118);

  /// Warm taupe — secondary text on cream.
  static const Color taupe = Color(0xFF7A6E5F);

  /// Camel/tan — the app's primary accent (light).
  static const Color camel = Color(0xFFB98A5E);

  /// Bronze — the deeper accent: borders, rules, icon accents.
  static const Color bronze = Color(0xFFA67C52);

  // ---- Dark palette: warm dark espresso ----
  /// Warm dark espresso — the app's page background (dark).
  static const Color espressoDark = Color(0xFF241B12);

  /// Warm espresso — surfaces in dark mode.
  static const Color espressoCard = Color(0xFF2B2118);

  /// Thin warm border on dark espresso.
  static const Color espressoBorder = Color(0xFF4A3B2A);

  /// Warm cream — main text on dark espresso.
  static const Color creamText = Color(0xFFEFE7D8);

  /// Muted warm taupe — secondary text on dark espresso.
  static const Color taupeLight = Color(0xFFB9A98F);

  /// Soft camel — the light accent in dark mode.
  static const Color camelSoft = Color(0xFFD2A679);

  /// Bronze, lightened for dark mode.
  static const Color bronzeLight = Color(0xFFC08A5A);

  // ---- Semantic colours (both modes) ----
  static const Color danger = Color(0xFFDC2626);
  static const Color warning = Color(0xFFD97706);
  static const Color success = Color(0xFF16A34A); // green: paid / settled

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  /// The accent for the current theme: soft camel in dark mode,
  /// bronze in light mode. Use this for icons and text accents.
  static Color accentFor(BuildContext context) =>
      isDark(context) ? camelSoft : bronze;

  /// Secondary text for the current theme. Never use the raw
  /// [taupe] in dark mode — it is too dark on espresso.
  static Color secondaryTextFor(BuildContext context) =>
      isDark(context) ? taupeLight : taupe;

  /// Sub-action button background: subtle cream in light mode,
  /// warm espresso surface in dark mode.
  static Color subButtonBg(BuildContext context) =>
      isDark(context) ? espressoCard : creamDeep;

  /// Subtle border for a sub-action button: a thin warm line in
  /// both modes, so the button still reads as a button against
  /// the blended card.
  static Color? subButtonBorder(BuildContext context) =>
      isDark(context) ? espressoBorder : creamBorder;

  /// Sub-action button label colour: dark text on the cream
  /// tint in light mode, cream on the espresso surface in dark
  /// mode.
  static Color subButtonFg(BuildContext context) =>
      isDark(context) ? creamText : espresso;

  /// Primary button background: camel in light mode, soft camel
  /// in dark mode. Flat — no gradient, no glow.
  static Color primaryButtonBg(BuildContext context) =>
      isDark(context) ? camelSoft : camel;

  /// Primary button label colour: dark espresso on camel in both
  /// modes — dark text on camel is the readable pairing (white
  /// on camel is not).
  static Color primaryButtonFg(BuildContext context) => espresso;

  /// Icon-chip tint for action rows: subtle cream in light mode,
  /// warm espresso surface in dark mode.
  static Color actionTint(BuildContext context) =>
      isDark(context) ? espressoCard : creamDeep;

  /// Icon colour for action rows: bronze in light mode, soft
  /// camel in dark mode.
  static Color actionIcon(BuildContext context) =>
      isDark(context) ? camelSoft : bronze;

  /// Hero panel background (welcome hero, summary hero): a flat
  /// subtle surface — cream-deep in light mode, warm espresso
  /// surface in dark mode. No gradient, no shadow.
  static Color heroBg(BuildContext context) =>
      isDark(context) ? espressoCard : creamDeep;

  /// Hero panel main text.
  static Color heroText(BuildContext context) =>
      isDark(context) ? creamText : espresso;

  /// Hero panel secondary text.
  static Color heroSecondaryText(BuildContext context) =>
      isDark(context) ? taupeLight : taupe;

  /// Hero panel thin border.
  static Color heroBorder(BuildContext context) =>
      isDark(context) ? espressoBorder : creamBorder;

  /// Flat header for the current theme: warm cream in light mode,
  /// warm dark espresso in dark mode, with a thin warm rule at
  /// the bottom. No gradient, no glow. Used as AppBar
  /// flexibleSpace and drawer header.
  static BoxDecoration headerDecorationOf(BuildContext context) =>
      BoxDecoration(
        color: isDark(context) ? espressoDark : cream,
        border: Border(
          bottom: BorderSide(
            color: isDark(context) ? espressoBorder : creamBorder,
          ),
        ),
      );

  /// A display heading in elegant serif (Playfair Display) with
  /// the theme's main text colour. Body text stays Inter.
  static TextStyle heading(
    BuildContext context, {
    double size = 18,
    FontWeight weight = FontWeight.bold,
  }) =>
      GoogleFonts.playfairDisplay(
        fontSize: size,
        fontWeight: weight,
        color: isDark(context) ? creamText : espresso,
      );

  /// Serif text theme for display/headline/title slots; body and
  /// labels stay Inter.
  static TextTheme _serifTitles(TextTheme base, Color textColor) =>
      base.copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        headlineSmall: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        titleLarge: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: GoogleFonts.playfairDisplay(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(color: textColor),
        bodyLarge: TextStyle(color: textColor),
      );

  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: camel,
      primary: camel,
      secondary: bronze,
      surface: cream,
      brightness: Brightness.light,
    ),
    useMaterial3: true,
    // Warm cream page; cards use the same colour, so they blend
    // in and read through their thin border, not a shadow.
    scaffoldBackgroundColor: cream,
    dividerColor: creamBorder,
    // Professional font (v4.5): Inter — clean, highly readable,
    // the standard for government and banking apps. Headings are
    // Playfair Display serif. Falls back to Roboto if a font has
    // not downloaded yet (needs internet once).
    textTheme: _serifTitles(GoogleFonts.interTextTheme(), espresso),
    appBarTheme: AppBarTheme(
      backgroundColor: cream,
      foregroundColor: espresso,
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: GoogleFonts.playfairDisplay(
        color: espresso,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: creamDeep,
      selectedColor: camel,
      labelStyle: const TextStyle(color: espresso),
      secondaryLabelStyle: const TextStyle(
        color: bronze,
        fontWeight: FontWeight.w600,
      ),
      side: const BorderSide(color: creamBorder),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      showCheckmark: false,
    ),
    // Blended cards: same colour as the page, no elevation, no
    // shadow — only the thin warm border separates them.
    cardTheme: const CardThemeData(
      color: cream,
      surfaceTintColor: cream,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(24)),
        side: BorderSide(color: creamBorder),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: camel,
      foregroundColor: espresso,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: camel,
        foregroundColor: espresso,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: creamDeep,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: creamBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: creamBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: bronze, width: 1.5),
      ),
      floatingLabelStyle: const TextStyle(color: bronze),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: camel,
      linearTrackColor: creamDeep,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: camel,
      contentTextStyle: TextStyle(color: espresso),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: cream,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: creamBorder),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: cream,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: creamBorder),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: cream,
      elevation: 0,
      titleTextStyle: GoogleFonts.playfairDisplay(
        color: espresso,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: creamBorder),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: cream,
      elevation: 0,
    ),
  );

  /// Dark mode: warm dark espresso surfaces, soft camel accent —
  /// the same warm family as the light theme, never teal, never
  /// blue, no glow.
  static final ThemeData dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: camelSoft,
      primary: camelSoft,
      secondary: bronzeLight,
      surface: espressoCard,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    scaffoldBackgroundColor: espressoDark,
    dividerColor: espressoBorder,
    textTheme: _serifTitles(GoogleFonts.interTextTheme(), creamText),
    appBarTheme: AppBarTheme(
      backgroundColor: espressoDark,
      foregroundColor: creamText,
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: GoogleFonts.playfairDisplay(
        color: creamText,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    cardTheme: const CardThemeData(
      color: espressoDark,
      surfaceTintColor: espressoDark,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(24)),
        side: BorderSide(color: espressoBorder),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: camelSoft,
      foregroundColor: espresso,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: camelSoft,
        foregroundColor: espresso,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: espressoCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: espressoBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: espressoBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: camelSoft, width: 1.5),
      ),
      floatingLabelStyle: const TextStyle(color: camelSoft),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: camelSoft,
      linearTrackColor: espressoBorder,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: camelSoft,
      contentTextStyle: TextStyle(color: espresso),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: espressoCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: espressoBorder),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: espressoCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: espressoBorder),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: espressoCard,
      selectedColor: espressoBorder,
      labelStyle: const TextStyle(color: creamText),
      secondaryLabelStyle: const TextStyle(
        color: camelSoft,
        fontWeight: FontWeight.w600,
      ),
      side: const BorderSide(color: espressoBorder),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      showCheckmark: false,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: espressoCard,
      elevation: 0,
      titleTextStyle: GoogleFonts.playfairDisplay(
        color: creamText,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: espressoBorder),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: espressoDark,
      elevation: 0,
    ),
  );
}

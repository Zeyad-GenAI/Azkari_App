import 'package:flutter/material.dart';

class AppTheme {
  static const Color darkBackground = Color(0xFF0B1F17);
  static const Color darkSurface = Color(0xFF12291E);
  static const Color darkSurfaceLight = Color(0xFF12291E);
  static const Color darkBorder = Color(0xFF2A4A38);
  static const Color lightBackground = Color(0xFFFBF7EE);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE5DCC3);
  static const Color primaryGreen = Color(0xFF0E5E3F);
  static const Color deepGreen = Color(0xFF14532D);
  static const Color primaryBlue = Color(0xFF0E5E3F);
  static const Color accentCyan = Color(0xFFC9A227);
  static const Color accentCyanDark = Color(0xFF9A7B1A);
  static const Color gold = Color(0xFFC9A227);
  static const Color goldDark = Color(0xFF9A7B1A);
  static const Color roseRed = Color(0xFFF43F5E);
  static const Color mutedSlate = Color(0xFF99A0B8);
  static const Color headingColor = Color(0xFFF4F6FA);
  static const Color inactiveDot = Color(0xFF515D6B);
  static const Color fieldFill = Color(0xFF142E22);
  static const Color fieldBorder = Color(0xFF2A4A38);
  static const Color skipPill = Color(0xFF0B1F17);
  static const Color signInLink = Color(0xFFC9A227);
  static const Color logoGradientStart = Color(0xFF0E5E3F);
  static const Color logoGradientEnd = Color(0xFFC9A227);
  static const Color lightHeading = Color(0xFF1F2A24);
  static const Color lightSecondary = Color(0xFF515D6B);
  static const LinearGradient brandGradient = LinearGradient(
    colors: [logoGradientStart, logoGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient bookingGradient = LinearGradient(
    colors: [Color(0xFF0E5E3F), Color(0xFF14532D), Color(0xFFC9A227)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFE7C65A), Color(0xFFC9A227), Color(0xFF9A7B1A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
  static Color surfaceColor(BuildContext context) =>
      isDark(context) ? darkSurface : lightSurface;
  static Color borderColor(BuildContext context) =>
      isDark(context) ? darkBorder : lightBorder;
  static Color secondaryTextColor(BuildContext context) =>
      isDark(context) ? mutedSlate : lightSecondary;
  static Color cyanColor(BuildContext context) =>
      isDark(context) ? accentCyan : accentCyanDark;
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: primaryGreen,
      secondary: gold,
      surface: darkSurface,
      onPrimary: Colors.white,
      onSecondary: darkBackground,
      onSurface: headingColor,
    ),
    scaffoldBackgroundColor: darkBackground,
    cardColor: darkSurface,
    dividerColor: darkBorder,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBackground,
      foregroundColor: headingColor,
      elevation: 0,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: fieldFill,
      hintStyle: const TextStyle(color: mutedSlate),
      labelStyle: const TextStyle(color: mutedSlate),
      prefixIconColor: mutedSlate,
      suffixIconColor: mutedSlate,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: fieldBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: fieldBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: gold, width: 1.8),
      ),
    ),
  );
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: primaryGreen,
      secondary: goldDark,
      surface: lightSurface,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: lightHeading,
    ),
    scaffoldBackgroundColor: lightBackground,
    cardColor: lightSurface,
    dividerColor: lightBorder,
    appBarTheme: const AppBarTheme(
      backgroundColor: lightBackground,
      foregroundColor: lightHeading,
      elevation: 0,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: headingColor,
      hintStyle: const TextStyle(color: lightSecondary),
      labelStyle: const TextStyle(color: lightSecondary),
      prefixIconColor: lightSecondary,
      suffixIconColor: lightSecondary,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: lightBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: lightBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: primaryGreen, width: 1.8),
      ),
    ),
  );
}

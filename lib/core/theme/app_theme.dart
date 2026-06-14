// ============================================
// App Theme — Soft Glass Morphism (Light + Dark)
// ============================================

import 'package:flutter/material.dart';

class AppTheme {
  // Primary palette
  static const primaryBlue = Color(0xFF5B9BD5);
  static const tealAccent = Color(0xFF009688);
  static const white = Colors.white;
  static const darkBg = Color(0xFF0D1117);
  static const darkCard = Color(0xFF1A1D24);
  static const textDark = Color(0xFF1A1A2E);
  static const textLight = Color(0xFF8B8B9E);
  static const divider = Color(0xFFE8ECF0);

  // ============================================
  // ☀️ Light Theme — soft glass
  // ============================================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFEFF3F8),
    colorScheme: const ColorScheme.light(
      primary: primaryBlue,
      secondary: tealAccent,
      surface: white,
    ),

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: white,
      foregroundColor: textDark,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle:
          TextStyle(color: textDark, fontSize: 18, fontWeight: FontWeight.w600),
      iconTheme: IconThemeData(color: textDark),
    ),

    // Glass cards
    cardTheme: CardThemeData(
      color: white.withOpacity(0.8),
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: white.withOpacity(0.9), width: 1.5),
      ),
    ),

    // Glass input fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: white.withOpacity(0.6),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: divider.withOpacity(0.5)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: divider.withOpacity(0.5)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: primaryBlue, width: 2),
      ),
      labelStyle: const TextStyle(color: textLight, fontSize: 14),
      hintStyle: const TextStyle(color: textLight, fontSize: 14),
    ),

    // Pill buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: white,
        elevation: 2,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        textStyle: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 0.5),
      ),
    ),

    // Bottom nav — solid (stable)
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: white,
      selectedItemColor: primaryBlue,
      unselectedItemColor: textLight,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontSize: 11),
    ),

    // FAB
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryBlue,
      foregroundColor: white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),

    // Typography
    iconTheme: const IconThemeData(color: textLight, size: 24),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
          color: textDark,
          fontWeight: FontWeight.w700,
          fontSize: 26,
          letterSpacing: -0.5),
      headlineMedium: TextStyle(
          color: textDark,
          fontWeight: FontWeight.w600,
          fontSize: 20,
          letterSpacing: -0.3),
      titleMedium:
          TextStyle(color: textDark, fontWeight: FontWeight.w600, fontSize: 16),
      bodyLarge: TextStyle(color: textDark, fontSize: 15, height: 1.6),
      bodyMedium: TextStyle(color: textLight, fontSize: 13, height: 1.5),
      labelMedium: TextStyle(
          color: textLight,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5),
    ),

    dividerTheme:
        const DividerThemeData(color: divider, thickness: 1, space: 0),
  );

  // ============================================
  // 🌙 Dark Theme — glass dark
  // ============================================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    colorScheme: const ColorScheme.dark(
      primary: primaryBlue,
      secondary: tealAccent,
      surface: darkCard,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBg,
      foregroundColor: white,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle:
          TextStyle(color: white, fontSize: 18, fontWeight: FontWeight.w600),
      iconTheme: IconThemeData(color: white),
    ),
    cardTheme: CardThemeData(
      color: darkCard.withOpacity(0.8),
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.white.withOpacity(0.08), width: 1.5),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkCard.withOpacity(0.6),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: primaryBlue, width: 2),
      ),
      labelStyle: const TextStyle(color: textLight, fontSize: 14),
      hintStyle: const TextStyle(color: textLight, fontSize: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: white,
        elevation: 2,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        textStyle: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 0.5),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkBg,
      selectedItemColor: primaryBlue,
      unselectedItemColor: textLight,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontSize: 11),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryBlue,
      foregroundColor: white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    iconTheme: const IconThemeData(color: textLight, size: 24),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
          color: white,
          fontWeight: FontWeight.w700,
          fontSize: 26,
          letterSpacing: -0.5),
      headlineMedium: TextStyle(
          color: white,
          fontWeight: FontWeight.w600,
          fontSize: 20,
          letterSpacing: -0.3),
      titleMedium:
          TextStyle(color: white, fontWeight: FontWeight.w600, fontSize: 16),
      bodyLarge: TextStyle(color: white, fontSize: 15, height: 1.6),
      bodyMedium: TextStyle(color: textLight, fontSize: 13, height: 1.5),
      labelMedium: TextStyle(
          color: textLight,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5),
    ),
    dividerTheme: DividerThemeData(
        color: Colors.white.withOpacity(0.06), thickness: 1, space: 0),
  );
}

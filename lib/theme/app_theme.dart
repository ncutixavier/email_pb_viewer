import 'package:flutter/material.dart';

class AppTheme {
  // --------------------
  // Light Theme
  // --------------------
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF2563EB),
      onPrimary: Colors.white,
      secondary: Color(0xFF22C55E),
      onSecondary: Colors.white,
      error: Color(0xFFDC2626),
      onError: Colors.white,
      surface: Colors.white,
      onSurface: Color(0xFF111827),
    ),

    scaffoldBackgroundColor: const Color(0xFFF9FAFB),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2563EB),
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    iconTheme: const IconThemeData(
      color: Color(0xFF2563EB),
    ),
  );

  // --------------------
  // Dark Theme
  // --------------------
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF60A5FA),
      onPrimary: Color(0xFF020617),
      secondary: Color(0xFF4ADE80),
      onSecondary: Color(0xFF020617),
      error: Color(0xFFF87171),
      onError: Color(0xFF020617),
      surface: Color(0xFF111827),
      onSurface: Color(0xFFE5E7EB),
    ),

    scaffoldBackgroundColor: const Color(0xFF020617),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF020617),
      foregroundColor: Color(0xFFE5E7EB),
      elevation: 0,
    ),

    iconTheme: const IconThemeData(
      color: Color(0xFF60A5FA),
    ),
  );
}

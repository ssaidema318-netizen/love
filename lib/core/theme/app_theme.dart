import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central theme definition for the app.
/// All screens should pull text styles from `Theme.of(context).textTheme`
/// instead of calling `GoogleFonts.cairo()` directly, so the whole app
/// stays consistent if the font or palette ever changes.
class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFF120B10);
  static const Color surface = Color(0xFF1D1119);
  static const Color primary = Color(0xFFC94F70);
  static const Color secondary = Color(0xFFE89AAE);
  static const Color gold = Color(0xFFD8B06A);
  static const Color textPrimary = Color(0xFFFFF7F8);
  static const Color textSecondary = Color(0xFFBFAEB4);

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: surface,
    ),
    textTheme: GoogleFonts.cairoTextTheme(
      const TextTheme().apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
    ),
  );
}

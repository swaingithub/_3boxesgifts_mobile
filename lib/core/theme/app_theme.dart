import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color darkGold = Color(0xFF996515);

  // Dark Theme Colors
  static const Color backgroundBlack = Color(0xFF0F0F0F);
  static const Color surfaceGrey = Color(0xFF1E1E1E);
  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xB3F5F5F5); // 70% opacity

  // Light Theme Colors
  static const Color backgroundWhite = Color(0xFFF8F8F8);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF0F0F0F);
  static const Color lightTextSecondary = Color(0xFF4A4A4A);

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: primaryGold,
      secondary: darkGold,
      surface: surfaceGrey,
      background: backgroundBlack,
      onPrimary: backgroundBlack,
      onSurface: darkTextPrimary,
    ),
    scaffoldBackgroundColor: backgroundBlack,
    cardTheme: CardThemeData(
      color: surfaceGrey,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.white.withOpacity(0.05)),
      ),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: primaryGold,
      ),
      displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: primaryGold,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 13,
        color: darkTextPrimary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 11,
        color: darkTextSecondary,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: backgroundBlack,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: primaryGold),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGold,
        foregroundColor: backgroundBlack,
        textStyle: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: primaryGold,
      contentTextStyle: TextStyle(color: backgroundBlack, fontWeight: FontWeight.bold),
      behavior: SnackBarBehavior.floating,
    ),
  );

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: primaryGold,
      secondary: darkGold,
      surface: surfaceWhite,
      background: backgroundWhite,
      onPrimary: surfaceWhite,
      onSurface: lightTextPrimary,
    ),
    scaffoldBackgroundColor: backgroundWhite,
    cardTheme: CardThemeData(
      color: surfaceWhite,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: primaryGold,
      ),
      displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: primaryGold,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 13,
        color: lightTextPrimary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 11,
        color: lightTextSecondary,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: primaryGold),
      titleTextStyle: TextStyle(
        color: lightTextPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGold,
        foregroundColor: Colors.white,
        textStyle: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: primaryGold,
      contentTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

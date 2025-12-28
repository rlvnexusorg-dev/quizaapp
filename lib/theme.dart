
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ----------------- COLORS -----------------

  static const Color primaryColor = Color(0xFF1A237E);
  static const Color secondaryColor = Color(0xFFFFAB00);
  static const Color accentColor = Color(0xFFD81B60);

  // ----------------- TEXT THEMES -----------------

  static final TextTheme _baseTextTheme = TextTheme(
    displayLarge: GoogleFonts.montserrat(fontSize: 48, fontWeight: FontWeight.bold),
    titleLarge: GoogleFonts.raleway(fontSize: 24, fontWeight: FontWeight.bold),
    bodyMedium: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.normal),
    labelLarge: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.bold),
  );

  static final TextTheme _lightTextTheme = _baseTextTheme.apply(
    bodyColor: Colors.black87,
    displayColor: Colors.black87,
  );

  static final TextTheme _darkTextTheme = _baseTextTheme.apply(
    bodyColor: Colors.white70,
    displayColor: Colors.white,
  );

  // ----------------- LIGHT THEME -----------------

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),

    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    ).copyWith(
      secondary: secondaryColor,
      error: accentColor,
    ),

    textTheme: _lightTextTheme,

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: _lightTextTheme.titleLarge?.copyWith(color: Colors.black87),
      iconTheme: const IconThemeData(color: Colors.black87),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: false,
      elevation: 8,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        textStyle: _lightTextTheme.labelLarge,
      ),
    ),


  );

  // ----------------- DARK THEME -----------------

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212),

    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
    ).copyWith(
      secondary: secondaryColor,
      error: accentColor,
    ),

    textTheme: _darkTextTheme,

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: _darkTextTheme.titleLarge?.copyWith(color: Colors.white),
      iconTheme: const IconThemeData(color: Colors.white),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E1E),
      selectedItemColor: secondaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: false,
      elevation: 8,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.black,
        backgroundColor: secondaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        textStyle: _darkTextTheme.labelLarge,
      ),
    ),

  );
}

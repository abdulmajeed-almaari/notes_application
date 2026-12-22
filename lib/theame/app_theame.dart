
import 'package:flutter/material.dart';

class AppTheme {

static const Color primaryColor = Color(0xFF176B67);
static const Color secondaryColor = Color(0xFF3D9690);
static const Color backgroundColor = Color(0xFFF6FAF9);
static const Color cardColor = Colors.white;
static const Color textColor = Color(0xFF263B39);
static const Color hintColor = Color(0xFF788B88);

  // الثيم الرئيسي
  static ThemeData lightTheme = ThemeData(

    useMaterial3: true,

    scaffoldBackgroundColor: backgroundColor,

    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      surface: cardColor,
    ),

    // تصميم AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),

    // تصميم الأزرار
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    // تصميم حقول الكتابة
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: const TextStyle(
        color: hintColor,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
        color: primaryColor,
          width: 1.5,
        ),
      ),
    ),

  );
}

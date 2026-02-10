import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color backgroundColor = Color(0xFF000000);
  static const Color cardColor = Color(0xFF121212);
  static const Color textColor = Color(0xFFFFFFFF);
  static const Color mutedTextColor = Color(0xFF888888);

  // GitHub-style heatmap colors
  static const List<Color> heatmapGreens = [
    Color(0xFF161B22), // level 0
    Color(0xFF0E4429), // level 1
    Color(0xFF006D32), // level 2
    Color(0xFF26A641), // level 3
    Color(0xFF39D353), // level 4
  ];

  static ThemeData get darkTheme => getTheme(useGoogleFonts: true);

  static ThemeData getTheme({required bool useGoogleFonts}) {
    final baseTextTheme = const TextTheme(
      displayLarge: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: textColor),
      bodyMedium: TextStyle(color: textColor),
    );

    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundColor,
      primaryColor: heatmapGreens[3],
      cardColor: cardColor,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF39D353),
        secondary: Color(0xFF26A641),
        surface: cardColor,
        background: backgroundColor,
      ),
      textTheme: useGoogleFonts ? GoogleFonts.interTextTheme(baseTextTheme) : baseTextTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: textColor,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

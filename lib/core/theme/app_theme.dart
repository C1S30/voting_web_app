import 'package:flutter/material.dart';

class ThemeColors {
  final Color primary;
  final Color secondary;
  final Color accent;

  ThemeColors(this.primary, this.secondary, this.accent);
}

class AppTheme {
  static ThemeColors getColors(bool isDarkMode) {
    return isDarkMode
      ? ThemeColors(Colors.white, Colors.grey[850]!, Colors.grey[700]!)
      : ThemeColors(Colors.black, Colors.grey[300]!, Colors.grey[600]!);
  }

  static ThemeData lightTheme(Color primaryColor, Color accentColor) {
    return ThemeData(
      fontFamily: "Aladin",
      brightness: Brightness.light,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.light(secondary: accentColor),
    );
  }

  static ThemeData darkTheme(Color primaryColor, Color accentColor) {
    return ThemeData(
      fontFamily: "Aladin",
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.dark(secondary: accentColor),
    );
  }
}

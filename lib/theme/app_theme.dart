import 'package:material_ui/material_ui.dart';

class AppTheme {
  // The old names are kept so the other files still work.
  static const Color espresso = Color(0xFF0F1021); // deep navy
  static const Color coffee = Color(0xFF6C3BFF); // electric purple
  static const Color caramel = Color(0xFF00E5FF); // neon cyan
  static const Color cream = Color(0xFFF1EEFF); // soft lavender

  // Light theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: cream,
    colorScheme: ColorScheme.fromSeed(
      seedColor: coffee,
      brightness: Brightness.light,
      primary: coffee,
      onPrimary: Colors.white,
      surface: cream,
      onSurface: espresso,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: cream,
      foregroundColor: espresso,
      elevation: 0,
    ),
  );

  // Dark theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: espresso,
    colorScheme: ColorScheme.fromSeed(
      seedColor: coffee,
      brightness: Brightness.dark,
      primary: caramel,
      onPrimary: espresso,
      surface: espresso,
      onSurface: cream,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: espresso,
      foregroundColor: cream,
      elevation: 0,
    ),
  );
}
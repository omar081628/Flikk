import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color background = Color(0xFF1a1a2e);
  static const Color primary = Colors.pink;
  static const Color cardBackground = Color(0xFF16213e);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.grey;
  static const Color success = Colors.green;
  static const Color error = Colors.red;
  static const Color rating = Colors.amber;

  // Theme Data
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.pink,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
        ),
      ),
    );
  }

  // Text Styles
  static const TextStyle heading1 = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static const TextStyle heading4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 18,
    color: textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    color: textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    color: textSecondary,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    color: textSecondary,
  );

  static const TextStyle roomCode = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: primary,
    letterSpacing: 10,
  );

  static const TextStyle codeInput = TextStyle(
    fontSize: 24,
    color: textPrimary,
    letterSpacing: 5,
  );

  // Button Styles
  static ButtonStyle primaryButton = ElevatedButton.styleFrom(
    backgroundColor: primary,
    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  );

  static ButtonStyle secondaryButton = OutlinedButton.styleFrom(
    side: const BorderSide(color: primary),
    padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  );

  static ButtonStyle fullWidthButton = ElevatedButton.styleFrom(
    backgroundColor: primary,
    padding: const EdgeInsets.symmetric(vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  );

  // Input Decoration
  static InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: textSecondary),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: textSecondary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: primary),
      ),
    );
  }

  // Box Decorations
  static BoxDecoration cardDecoration = BoxDecoration(
    color: textPrimary.withOpacity(0.1),
    borderRadius: BorderRadius.circular(15),
  );

  static BoxDecoration movieCardShadow = BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
}

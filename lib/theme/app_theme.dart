import 'package:flutter/material.dart';

class AppTheme {
  static const Color verdeNeon = Color(0xFF00E600);
  static const Color textoNegro = Color(0xFF1A1A1A);
  static const Color surface = Colors.white;
  static const Color background = Color(0xFFF5F7F5);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      primaryColor: verdeNeon,
      // ignore: deprecated_member_use
      colorScheme: ColorScheme.fromSeed(
        seedColor: verdeNeon,
        background: background,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textoNegro,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: textoNegro),
      ),
    );
  }
}

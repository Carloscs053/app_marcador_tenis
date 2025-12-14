import 'package:flutter/material.dart';
import 'package:marcador_tenis/presentation/screens/home_screen.dart';
import 'package:marcador_tenis/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Marcador de Tenis",
      theme: AppTheme.lightTheme,
      home: HomeScreen(),
    );
  }
}

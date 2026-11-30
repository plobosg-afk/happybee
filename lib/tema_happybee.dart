import 'package:flutter/material.dart';

class TemaHappyBee {
  static const Color amarilloPrincipal = Color(0xFFFEEF2F);
  static const Color azulPrincipal = Color(0xFF2773BA);
  static const Color cremaFondo = Color(0xFFFDFAD7);
  static const Color azulMedio = Color(0xFF72A4D2);
  static const Color azulSuave = Color(0xFF98BBDE);
  static const Color celesteClaro = Color(0xFFCFE3F6);
  static const Color negroFranjas = Color(0xFF231F20);
  static const Color celesteAlas = Color(0xFF6F9FAF);

  static ThemeData construirTema() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cremaFondo,
      colorScheme: ColorScheme.fromSeed(
        seedColor: azulPrincipal,
        primary: azulPrincipal,
        secondary: amarilloPrincipal,
        surface: cremaFondo,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: azulPrincipal,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: azulPrincipal,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: azulMedio),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: azulSuave),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: azulPrincipal, width: 2),
        ),
      ),
    );
  }
}
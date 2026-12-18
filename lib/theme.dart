import 'package:flutter/material.dart';

const pColor = Color(0xFF00897B);
const bColor = Color(0xFFF5F5F5);
const tColor = Color.fromARGB(255, 220, 241, 240);

const nameStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
const secondaryStyle = TextStyle(fontSize: 14, color: Color(0xFF757575));
const errorStyle = TextStyle(color: Colors.red);

ThemeData buildTheme() {
  final round8 = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: pColor, primary: pColor),
    scaffoldBackgroundColor: bColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: pColor, 
      foregroundColor: Colors.white),
    cardTheme: CardThemeData(
      color: Colors.white,
      shape: round8,
      margin: const EdgeInsets.symmetric(vertical: 4) // since i need 4 from top and 4 from bottom
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: pColor,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        shape: round8
      )
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: pColor,
        minimumSize: const Size.fromHeight(48),
        shape: round8
      )
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(), // so i dont have to put decoration for each textfield i have
    )
  );
}
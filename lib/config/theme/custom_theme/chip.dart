import 'package:flutter/material.dart';

class AppChipTheme {
  AppChipTheme._();

  static ChipThemeData lightTheme = ChipThemeData(
    disabledColor: Colors.grey.withValues(alpha:0.4),
    labelStyle: const TextStyle(fontSize: 12, color: Colors.black),
    selectedColor: Color(0xFF6B46C1),
    padding: const EdgeInsets.all(12.0),
    checkmarkColor: Colors.white,
    elevation: 0,
  );

  static const ChipThemeData darkTheme = ChipThemeData(
    disabledColor: Colors.grey,
    labelStyle: TextStyle(fontSize: 12, color: Colors.white),
    selectedColor: Color(0xFF6B46C1),
    padding: EdgeInsets.all(12.0),
    checkmarkColor: Colors.white,
    elevation: 0,
  );
}

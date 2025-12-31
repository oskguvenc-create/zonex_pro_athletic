import 'package:flutter/material.dart';

class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: const Color(0xFF6C5CE7),
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorSchemeSeed: const Color(0xFF6C5CE7),
    scaffoldBackgroundColor: const Color(0xFF050B18),
  );
}

import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryRed = Color(0xFFCC0000);
  static const Color darkBg = Color(0xFF1A1A2E);
  static const Color cardBg = Color(0xFF16213E);
  static const Color surfaceBg = Color(0xFF0F3460);

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBg,
        colorScheme: const ColorScheme.dark(
          primary: primaryRed,
          surface: cardBg,
        ),
      );
}

class TypeColors {
  static const Map<String, Color> background = {
    'Grass': Color(0xFF4CAF50),
    'Poison': Color(0xFF9C27B0),
    'Fire': Color(0xFFFF5722),
    'Flying': Color(0xFF64B5F6),
    'Water': Color(0xFF2196F3),
    'Electric': Color(0xFFFFC107),
    'Ghost': Color(0xFF673AB7),
    'Dark': Color(0xFF546E7A),
    'Psychic': Color(0xFFE91E63),
    'Dragon': Color(0xFF3F51B5),
    'Normal': Color(0xFF9E9E9E),
    'Fighting': Color(0xFFF44336),
    'Steel': Color(0xFF607D8B),
    'Ice': Color(0xFF00BCD4),
    'Rock': Color(0xFF795548),
    'Fairy': Color(0xFFF06292),
    'Ground': Color(0xFFFF8F00),
    'Bug': Color(0xFF8BC34A),
  };

  static Color getColor(String type) =>
      background[type] ?? const Color(0xFF9E9E9E);

  static Color getTextColor(String type) {
    final bg = getColor(type);
    final luminance = bg.computeLuminance();
    return luminance > 0.4 ? Colors.black87 : Colors.white;
  }
}

// Warna untuk stat bars
Color statColor(int value) {
  if (value >= 100) return const Color(0xFF4CAF50);
  if (value >= 70) return const Color(0xFFFFC107);
  return const Color(0xFFFF5722);
}

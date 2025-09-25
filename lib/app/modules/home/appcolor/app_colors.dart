import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFE82668);        // Elegant rose pink
  static const secondary = Color(0xFFFCE4EC);      // Soft light pink
  static const background = Color(0xFFF5F5F5);     // Light gray background
  static const cardBackground = Colors.white;      // Pure white
  static const textPrimary = Color(0xFF212121);    // Dark gray for text
  static const textSecondary = Color(0xFF757575);  // Medium gray for secondary text
  static const accent = Color(0xFFD81B60);         // Deep pink accent
  static const divider = Color(0xFFE0E0E0);        // Light gray for dividers

  static final primaryGradient = LinearGradient(
    colors: [Color(0xFFE91E63), Color(0xFFD81B60)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
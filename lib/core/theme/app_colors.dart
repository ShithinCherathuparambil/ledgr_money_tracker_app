import 'package:flutter/material.dart';

class AppColors {
  // Natural High-Contrast Palette
  static const Color background = Color(0xFF0B132B); // Deepest Navy
  static const Color surface = Color(0xFF1C2541); // Midnight Navy
  static const Color primary = Color(0xFF84A98C); // Sage/Olive Green
  static const Color secondary = Color(0xFF52796F); // Darker Sage
  static const Color accent = Color(0xFFBC6C25); // Coffee Brown

  static const Color error = Color(0xFFBC4749); // Muted Red
  static const Color success = Color(0xFF6A994E); // Forest Green
  static const Color warning = Color(0xFFDDA15E); // Sandy Brown

  // Text Colors
  static const Color textPrimary = Color(0xFFE0E1DD); // Off-white/Cream
  static const Color textSecondary = Color(0xFF778DA9); // Muted Blue-Grey
  static const Color textTertiary = Color(0xFF415A77); // Dark Slate Blue

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFFCAD2C5)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color(0xFFDDA15E)],
  );
}

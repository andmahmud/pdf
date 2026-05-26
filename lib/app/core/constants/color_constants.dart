import 'package:flutter/material.dart';

class ColorConstants {
  static const primary = Color(0xFF6C63FF);
  static const primaryDark = Color(0xFF5A52D5);
  static const primaryLight = Color(0xFF8B85FF);
  static const accent = Color(0xFF00D9A6);
  static const accentDark = Color(0xFF00B88C);
  static const warning = Color(0xFFFFB74D);
  static const error = Color(0xFFFF5252);
  static const surface = Color(0xFFF0F2F5);
  static const surfaceDark = Color(0xFF121212);
  static const cardLight = Colors.white;
  static const cardDark = Color(0xFF1E1E1E);
  static const textPrimary = Color(0xFF1A1A2E);
  static const textSecondary = Color(0xFF6B7280);
  static const divider = Color(0xFFE5E7EB);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFFFF6584)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const List<Color> filterCardColors = [
    Color(0xFFEEF2FF),
    Color(0xFFF5F3FF),
    Color(0xFFECFDF5),
    Color(0xFFFFFBEB),
  ];
}

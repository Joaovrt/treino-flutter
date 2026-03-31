import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2196F3);
  static const Color secondary = Color(0xFF4CAF50);
  static const Color accent = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);

  static const Color background = Colors.white;
  static const Color textSecondary = Color(0xFF757575);
  static const Color textMuted = Colors.grey;

  static Color get genreBadge => secondary.withValues(alpha: 0.8);
  static Color get typeBadge => primary.withValues(alpha: 0.8);
  static Color get scoreBackground => Colors.black.withValues(alpha: 0.7);
  static Color get rankBadge => error.withValues(alpha: 0.8);
}
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2196F3); // Azul principal
  static const Color secondary = Color(0xFF4CAF50); // Verde secundário
  static const Color accent = Color(0xFFFFC107); // Amarelo para destaques
  static const Color error = Color(0xFFF44336); // Vermelho para erros

  static const Color background = Colors.white;
  static const Color surface = Colors.white;
  static const Color textPrimary = Colors.black;
  static const Color textSecondary = Color(0xFF757575); // Cinza escuro para texto secundário
  static const Color textMuted = Colors.grey; // Cinza claro para texto muted

  static Color get genreBadge => secondary.withValues(alpha: 0.8); // Badge de gêneros
  static Color get typeBadge => primary.withValues(alpha: 0.8); // Badge de tipo
  static Color get scoreBackground => Colors.black.withValues(alpha: 0.7); // Fundo do score
  static Color get rankBadge => error.withValues(alpha: 0.8); // Badge de ranking
  static const Color starColor = accent; // Cor da estrela
}
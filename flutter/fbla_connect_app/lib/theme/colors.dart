import 'package:flutter/material.dart';

abstract class FBLAColors {
  // Brand
  static const Color primary = Color(0xFF003471);
  static const Color accent = Color(0xFFFFC846);
  static const Color secondaryBlue = Color(0xFF4A7FC1);
  static const Color paleBlue = Color(0xFFE8F4FF);
  static const Color lightBlue = Color(0xFFB5D4F4);

  // Backgrounds
  static const Color bgPrimary = Color(0xFFFFFFFF);
  static const Color bgSecondary = Color(0xFFF5F5F7);
  static const Color bgTertiary = Color(0xFFEEEEF2);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Border
  static const Color border = Color(0xFFE5E7EB);

  // Gradients
  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF003471), Color(0xFF4A7FC1)],
  );

  static const List<LinearGradient> announcementGradients = [
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF003471), Color(0xFF4A7FC1)],
    ),
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF1a4a8a), Color(0xFF003471)],
    ),
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF003471), Color(0xFF2a5a9a)],
    ),
  ];

  // Category colors for hub items
  static Color categoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'study guides':
        return primary;
      case 'templates':
        return success;
      case 'events':
        return warning;
      case 'practice':
        return secondaryBlue;
      default:
        return textSecondary;
    }
  }

  // Badge colors by category
  static Color badgeBg(String category) {
    switch (category.toLowerCase()) {
      case 'competition':
        return const Color(0xFFFFC846);
      case 'engagement':
        return const Color(0xFFE6F1FB);
      case 'service':
        return const Color(0xFFE1F5EE);
      case 'leadership':
        return const Color(0xFFFAEEDA);
      case 'special':
        return const Color(0xFFEEEDFE);
      default:
        return const Color(0xFFF5F5F7);
    }
  }

  static Color badgeText(String category) {
    switch (category.toLowerCase()) {
      case 'competition':
        return primary;
      case 'engagement':
        return primary;
      case 'service':
        return const Color(0xFF085041);
      case 'leadership':
        return const Color(0xFF633806);
      case 'special':
        return const Color(0xFF3C3489);
      default:
        return textSecondary;
    }
  }
}

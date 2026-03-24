import 'package:flutter/material.dart';
import '../theme/colors.dart';

class FBLABadge {
  final String id;
  final String name;
  final String description;
  final String category; // 'competition', 'engagement', 'service', 'leadership', 'special'
  final DateTime? earnedAt;
  final int? progress;
  final int? target;

  const FBLABadge({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    this.earnedAt,
    this.progress,
    this.target,
  });

  bool get isEarned => earnedAt != null;
  bool get isInProgress => !isEarned && progress != null && target != null;

  Color get bgColor => FBLAColors.badgeBg(category);
  Color get textColor => FBLAColors.badgeText(category);

  String get icon {
    switch (category.toLowerCase()) {
      case 'competition':
        return '⭐';
      case 'engagement':
        return '✓';
      case 'service':
        return '♥';
      case 'leadership':
        return '♛';
      case 'special':
        return '◆';
      default:
        return '●';
    }
  }

  factory FBLABadge.fromJson(Map<String, dynamic> json) {
    return FBLABadge(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'engagement',
      earnedAt: json['earned_at'] != null
          ? DateTime.parse(json['earned_at'] as String)
          : null,
      progress: json['progress'] as int?,
      target: json['target'] as int?,
    );
  }
}

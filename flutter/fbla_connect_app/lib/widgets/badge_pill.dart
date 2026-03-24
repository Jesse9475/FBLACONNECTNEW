import 'package:flutter/material.dart';
import '../models/badge.dart';

class BadgePill extends StatelessWidget {
  final FBLABadge badge;
  final bool large;

  const BadgePill({super.key, required this.badge, this.large = false});

  @override
  Widget build(BuildContext context) {
    final fontSize = large ? 11.0 : 9.0;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: large ? 8 : 5, vertical: large ? 4 : 3),
      decoration: BoxDecoration(
        color: badge.bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(badge.icon, style: TextStyle(fontSize: fontSize)),
          const SizedBox(width: 3),
          Text(
            badge.name,
            style: TextStyle(
              color: badge.textColor,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

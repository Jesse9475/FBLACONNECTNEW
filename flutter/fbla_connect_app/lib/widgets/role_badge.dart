import 'package:flutter/material.dart';
import '../models/user.dart';
import '../theme/colors.dart';

class RoleBadge extends StatelessWidget {
  final UserRole role;

  const RoleBadge({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    if (role == UserRole.member) return const SizedBox.shrink();

    String label;
    Color bg;
    Color textColor;

    switch (role) {
      case UserRole.chapterAdvisor:
        label = 'ADVISOR';
        bg = FBLAColors.secondaryBlue;
        textColor = Colors.white;
        break;
      case UserRole.districtAdvisor:
        label = 'DISTRICT';
        bg = FBLAColors.secondaryBlue;
        textColor = Colors.white;
        break;
      case UserRole.admin:
        label = 'ADMIN';
        bg = FBLAColors.accent;
        textColor = FBLAColors.primary;
        break;
      default:
        return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 8,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/colors.dart';

class FBLABottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int unreadMessages;

  const FBLABottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.unreadMessages = 0,
  });

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return Container(
      height: 64 + bottomPadding,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: FBLAColors.border, width: 0.5)),
      ),
      child: Row(
        children: [
          _NavItem(
            label: 'Home',
            icon: currentIndex == 0 ? Icons.home : Icons.home_outlined,
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            label: 'Messages',
            icon: currentIndex == 1 ? Icons.chat_bubble : Icons.chat_bubble_outline,
            isActive: currentIndex == 1,
            badgeCount: unreadMessages,
            onTap: () => onTap(1),
          ),
          _NavItem(
            label: 'Events',
            icon: currentIndex == 2 ? Icons.calendar_month : Icons.calendar_month_outlined,
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavItem(
            label: 'Hub',
            icon: currentIndex == 3 ? Icons.folder : Icons.folder_outlined,
            isActive: currentIndex == 3,
            onTap: () => onTap(3),
          ),
          _NavItem(
            label: 'Profile',
            icon: currentIndex == 4 ? Icons.person : Icons.person_outline,
            isActive: currentIndex == 4,
            onTap: () => onTap(4),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final int badgeCount;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.isActive,
    this.badgeCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? FBLAColors.primary : FBLAColors.textTertiary;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, size: 24, color: color),
                if (badgeCount > 0)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: FBLAColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

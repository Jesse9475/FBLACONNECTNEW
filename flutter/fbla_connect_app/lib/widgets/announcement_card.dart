import 'package:flutter/material.dart';
import '../models/announcement.dart';
import '../theme/colors.dart';

class AnnouncementCard extends StatelessWidget {
  final Announcement announcement;
  final int index;
  final VoidCallback? onTap;

  const AnnouncementCard({
    super.key,
    required this.announcement,
    this.index = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = FBLAColors.announcementGradients[index % FBLAColors.announcementGradients.length];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 240,
        height: 110,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ANNOUNCEMENT',
              style: TextStyle(
                color: FBLAColors.accent,
                fontSize: 9,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              announcement.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Text(
              announcement.scopeLabel,
              style: const TextStyle(
                color: FBLAColors.lightBlue,
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

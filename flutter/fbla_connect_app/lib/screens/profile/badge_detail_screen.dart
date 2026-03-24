import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../theme/colors.dart';
import '../../models/badge.dart';

class BadgeDetailScreen extends StatelessWidget {
  const BadgeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileProvider>();
    final earned = profile.earnedBadges;
    final inProgress = profile.inProgressBadges;

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Achievements', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (earned.isNotEmpty) ...[
            Text('Earned (${earned.length})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: FBLAColors.textSecondary)),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 1.5),
              itemCount: earned.length,
              itemBuilder: (_, i) => _BadgeCard(badge: earned[i]),
            ),
            const SizedBox(height: 20),
          ],
          if (inProgress.isNotEmpty) ...[
            Text('In progress (${inProgress.length})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: FBLAColors.textSecondary)),
            const SizedBox(height: 10),
            ...inProgress.map((b) => _InProgressCard(badge: b)),
            const SizedBox(height: 20),
          ],
          const Text('Available', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: FBLAColors.textSecondary)),
          const SizedBox(height: 10),
          _BadgeCard(
            badge: FBLABadge(id: 'lock1', name: 'Chapter Leader', description: 'Hold a chapter officer position', category: 'leadership'),
            locked: true,
          ),
          const SizedBox(height: 8),
          _BadgeCard(
            badge: FBLABadge(id: 'lock2', name: 'District Rep', description: 'Represent your chapter at district level', category: 'competition'),
            locked: true,
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final FBLABadge badge;
  final bool locked;

  const _BadgeCard({required this.badge, this.locked = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: locked ? FBLAColors.bgSecondary : badge.bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: locked ? FBLAColors.border : Colors.transparent, width: 0.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Text(badge.icon, style: TextStyle(fontSize: 20, color: locked ? Colors.transparent : null)),
              if (locked) const Icon(Icons.lock, size: 20, color: FBLAColors.textTertiary),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            badge.name,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: locked ? FBLAColors.textTertiary : badge.textColor),
            textAlign: TextAlign.center,
          ),
          if (badge.earnedAt != null)
            Text(
              'Earned ${_formatDate(badge.earnedAt!)}',
              style: TextStyle(fontSize: 9, color: locked ? FBLAColors.textTertiary : badge.textColor.withOpacity(0.7)),
            ),
        ],
      ),
    );
  }

  String _formatDate(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';
  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
}

class _InProgressCard extends StatelessWidget {
  final FBLABadge badge;

  const _InProgressCard({required this.badge});

  @override
  Widget build(BuildContext context) {
    final progress = badge.progress ?? 0;
    final target = badge.target ?? 1;
    final pct = (progress / target).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FBLAColors.border, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: badge.bgColor,
              shape: BoxShape.circle,
              border: Border.all(color: FBLAColors.border, width: 1),
            ),
            alignment: Alignment.center,
            child: Text(badge.icon, style: const TextStyle(fontSize: 16)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(badge.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text(badge.description, style: const TextStyle(fontSize: 11, color: FBLAColors.textSecondary)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(value: pct, backgroundColor: FBLAColors.bgTertiary, color: FBLAColors.accent, minHeight: 4),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('$progress/$target', style: const TextStyle(fontSize: 10, color: FBLAColors.textTertiary)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/badge_pill.dart';
import '../../widgets/role_gate.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<AuthProvider>().currentUser;
      if (user != null) {
        context.read<ProfileProvider>().loadBadges(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final profile = context.watch<ProfileProvider>();

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: FBLAColors.primary)));
    }

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      body: CustomScrollView(
        slivers: [
          // Blue gradient app bar
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: FBLAColors.primary,
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined, color: Colors.white),
                onPressed: () => context.push(Routes.settings),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: FBLAColors.blueGradient),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar + info
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const SizedBox(height: 52),
                    Positioned(
                      top: -28,
                      left: 16,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: FBLAColors.primary,
                          border: Border.all(
                            color: user.isAdvisor ? FBLAColors.accent : Colors.white,
                            width: user.isAdvisor ? 3 : 4,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          user.initials,
                          style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
                // Name + details
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.displayName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text(
                        '@${user.username}${user.chapterName != null ? ' · ${user.chapterName}' : ''}',
                        style: const TextStyle(fontSize: 12, color: FBLAColors.textSecondary),
                      ),
                      if (user.school != null)
                        Text(
                          '${user.role == UserRole.member ? '${user.grade}th grade · ' : ''}${user.school}',
                          style: const TextStyle(fontSize: 12, color: FBLAColors.textSecondary),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Stats row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _StatsRow(user: user),
                ),
                const SizedBox(height: 16),
                // Achievements
                if (profile.earnedBadges.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        const Text('Achievements', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => context.push(Routes.badgeDetail),
                          child: const Text('See all →', style: TextStyle(fontSize: 11, color: FBLAColors.secondaryBlue)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: profile.earnedBadges.take(6).map((b) => BadgePill(badge: b)).toList(),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                // Next achievement
                if (profile.nextBadge != null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _NextAchievement(badge: profile.nextBadge!),
                  ),
                  const SizedBox(height: 16),
                ],
                // Action buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => context.push(Routes.editProfile),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: FBLAColors.textPrimary,
                            side: const BorderSide(color: FBLAColors.border),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                          child: const Text('Edit profile', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () => context.push(Routes.settings),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: FBLAColors.textPrimary,
                          side: const BorderSide(color: FBLAColors.border),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                        child: const Icon(Icons.settings_outlined, size: 18),
                      ),
                    ],
                  ),
                ),
                // Advisor tools card
                RoleGate(
                  minimumRole: UserRole.chapterAdvisor,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: GestureDetector(
                      onTap: () => context.push(Routes.adminPanel),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: FBLAColors.paleBlue,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: FBLAColors.secondaryBlue, width: 0.5),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.workspace_premium, color: FBLAColors.primary, size: 20),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Advisor tools', style: TextStyle(fontWeight: FontWeight.bold, color: FBLAColors.primary, fontSize: 13)),
                                  Text('Manage members, codes & analytics', style: TextStyle(fontSize: 11, color: FBLAColors.textSecondary)),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: FBLAColors.primary, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: TextButton(
                    onPressed: () => _confirmSignOut(context),
                    child: const Text('Sign out', style: TextStyle(color: FBLAColors.error, fontSize: 12)),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmSignOut(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('You\'ll need to sign back in to access your account.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await context.read<AuthProvider>().signOut();
            },
            child: const Text('Sign out', style: TextStyle(color: FBLAColors.error)),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final AppUser user;

  const _StatsRow({required this.user});

  @override
  Widget build(BuildContext context) {
    final stats = user.isAdvisor
        ? [
            ('${user.membersManaged}', 'Members'),
            ('${user.eventsCreated}', 'Events'),
            ('${user.announcementsPosted}', 'Announcements'),
          ]
        : [
            ('${user.eventsAttended}', 'Events'),
            ('${user.badgesEarned}', 'Badges'),
            ('${user.competitionWins}', 'Wins'),
          ];

    return Row(
      children: stats.asMap().entries.map((e) {
        final idx = e.key;
        final stat = e.value;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: idx < 2 ? 8 : 0),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: FBLAColors.bgSecondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Text(stat.$1, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: FBLAColors.primary)),
                const SizedBox(height: 2),
                Text(stat.$2, style: const TextStyle(fontSize: 10, color: FBLAColors.textTertiary)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _NextAchievement extends StatelessWidget {
  final badge;

  const _NextAchievement({required this.badge});

  @override
  Widget build(BuildContext context) {
    final progress = badge.progress ?? 0;
    final target = badge.target ?? 1;
    final pct = (progress / target).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: FBLAColors.bgSecondary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: FBLAColors.border, width: 1.5, style: BorderStyle.solid),
            ),
            alignment: Alignment.center,
            child: Text(badge.icon, style: const TextStyle(fontSize: 12)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(badge.name, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                Text('$progress/$target', style: const TextStyle(fontSize: 10, color: FBLAColors.textTertiary)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 56,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: pct,
                    backgroundColor: FBLAColors.bgTertiary,
                    color: FBLAColors.accent,
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

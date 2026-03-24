import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              const Text(
                'I am a...',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: FBLAColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Select your role to get started.',
                style: TextStyle(
                  fontSize: 15,
                  color: FBLAColors.textSecondary,
                ),
              ),
              const SizedBox(height: 40),
              _RoleCard(
                icon: Icons.school,
                title: 'Member (Student)',
                subtitle: 'Browse the feed, attend events, and connect with your chapter.',
                onTap: () {
                  context.read<AuthProvider>().setRole(UserRole.member);
                  context.go(Routes.memberName);
                },
              ),
              const SizedBox(height: 16),
              _RoleCard(
                icon: Icons.workspace_premium,
                title: 'Advisor',
                subtitle: 'Manage your chapter, post announcements, and guide your members.',
                isAdvisor: true,
                onTap: () {
                  context.read<AuthProvider>().setRole(UserRole.chapterAdvisor);
                  context.go(Routes.advisorCode);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isAdvisor;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isAdvisor = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isAdvisor ? FBLAColors.paleBlue : FBLAColors.bgSecondary,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isAdvisor ? FBLAColors.secondaryBlue : FBLAColors.border,
            width: isAdvisor ? 1.5 : 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: isAdvisor ? FBLAColors.primary : FBLAColors.bgTertiary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isAdvisor ? Colors.white : FBLAColors.textSecondary,
                size: 26,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: FBLAColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: FBLAColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: FBLAColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

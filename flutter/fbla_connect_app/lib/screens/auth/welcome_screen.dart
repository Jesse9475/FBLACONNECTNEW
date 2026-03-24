import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),
              // Logo & branding
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: FBLAColors.accent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'F',
                        style: TextStyle(
                          color: FBLAColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 44,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'FBLA Connect',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 32,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Elevate Your Future',
                      style: TextStyle(
                        color: FBLAColors.accent,
                        fontSize: 16,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 3),
              // Actions
              FBLAButton(
                text: 'Create an account',
                variant: FBLAButtonVariant.secondary,
                isFullWidth: true,
                onPressed: () => context.push(Routes.phoneEntry),
              ),
              const SizedBox(height: 12),
              FBLAButton(
                text: 'Sign in with phone',
                variant: FBLAButtonVariant.outline,
                isFullWidth: true,
                onPressed: () => context.push(Routes.phoneEntry),
              ),
              const SizedBox(height: 12),
              _GoogleSignInButton(
                onPressed: () async {
                  final auth = context.read<AuthProvider>();
                  await auth.signInWithGoogle();
                  // Router handles redirect
                },
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  'Having trouble? Contact your advisor.',
                  style: TextStyle(color: FBLAColors.lightBlue, fontSize: 12),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _GoogleSignInButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: FBLAColors.border),
              ),
              alignment: Alignment.center,
              child: const Text('G', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.red)),
            ),
            const SizedBox(width: 10),
            const Text(
              'Continue with Google',
              style: TextStyle(
                color: FBLAColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

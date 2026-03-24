import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';
import '../../../widgets/fbla_text_field.dart';

class NameAvatarScreen extends StatefulWidget {
  const NameAvatarScreen({super.key});

  @override
  State<NameAvatarScreen> createState() => _NameAvatarScreenState();
}

class _NameAvatarScreenState extends State<NameAvatarScreen> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OnboardingHeader(step: 1, total: 5),
                const SizedBox(height: 24),
                const Text(
                  'What\'s your name?',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This is how you\'ll appear to your chapter.',
                  style: TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
                ),
                const SizedBox(height: 32),
                // Avatar placeholder
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          color: FBLAColors.bgSecondary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.person, size: 40, color: FBLAColors.textTertiary),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: const BoxDecoration(
                            color: FBLAColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt, size: 14, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Text('Add photo (optional)', style: TextStyle(color: FBLAColors.secondaryBlue, fontSize: 12)),
                ),
                const SizedBox(height: 24),
                FBLATextField(
                  controller: _nameController,
                  label: 'Full name',
                  placeholder: 'Alex Student',
                  textInputAction: TextInputAction.next,
                  validator: (v) => v == null || v.trim().isEmpty ? 'Enter your name' : null,
                ),
                const SizedBox(height: 16),
                FBLATextField(
                  controller: _usernameController,
                  label: 'Username',
                  placeholder: 'alexs',
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: Text('@', style: TextStyle(color: FBLAColors.textSecondary)),
                  ),
                  textInputAction: TextInputAction.done,
                  validator: (v) => v == null || v.trim().isEmpty ? 'Choose a username' : null,
                ),
                const Spacer(),
                FBLAButton(
                  text: 'Continue',
                  isFullWidth: true,
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      context.read<AuthProvider>().completeOnboarding({
                        'display_name': _nameController.text.trim(),
                        'username': _usernameController.text.trim(),
                      });
                      context.push(Routes.memberSchool);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingHeader extends StatelessWidget {
  final int step;
  final int total;

  const OnboardingHeader({super.key, required this.step, required this.total});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(total, (i) => Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: i < total - 1 ? 4 : 0),
              decoration: BoxDecoration(
                color: i < step ? FBLAColors.primary : FBLAColors.bgTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          )),
        ),
        const SizedBox(height: 8),
        Text(
          'Step $step of $total',
          style: const TextStyle(color: FBLAColors.textTertiary, fontSize: 12),
        ),
      ],
    );
  }
}

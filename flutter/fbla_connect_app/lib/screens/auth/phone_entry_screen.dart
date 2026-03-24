import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_button.dart';
import '../../widgets/fbla_text_field.dart';

class PhoneEntryScreen extends StatefulWidget {
  const PhoneEntryScreen({super.key});

  @override
  State<PhoneEntryScreen> createState() => _PhoneEntryScreenState();
}

class _PhoneEntryScreenState extends State<PhoneEntryScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final auth = context.read<AuthProvider>();
    await auth.sendCode(_controller.text.trim());
    if (mounted && auth.state == AuthState.waitingForCode) {
      context.push(Routes.smsVerify);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isLoading = auth.state == AuthState.sendingCode;

    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Sign in',
          style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                const Text(
                  'Enter your phone number',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'We\'ll send you a 6-digit code to verify your identity.',
                  style: TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
                ),
                const SizedBox(height: 32),
                FBLATextField(
                  controller: _controller,
                  label: 'Phone number',
                  placeholder: '+1 (555) 000-0000',
                  keyboardType: TextInputType.phone,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _send(),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Enter your phone number';
                    return null;
                  },
                ),
                if (auth.error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    auth.error!,
                    style: const TextStyle(color: FBLAColors.error, fontSize: 13),
                  ),
                ],
                const SizedBox(height: 4),
                const Text(
                  'Demo: Use any phone number. Code is always 123456.',
                  style: TextStyle(color: FBLAColors.textTertiary, fontSize: 11),
                ),
                const Spacer(),
                FBLAButton(
                  text: 'Send code',
                  isFullWidth: true,
                  isLoading: isLoading,
                  onPressed: isLoading ? null : _send,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_button.dart';

class SmsVerifyScreen extends StatefulWidget {
  const SmsVerifyScreen({super.key});

  @override
  State<SmsVerifyScreen> createState() => _SmsVerifyScreenState();
}

class _SmsVerifyScreenState extends State<SmsVerifyScreen> {
  final _controller = TextEditingController();
  String _code = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_code.length != 6) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.verifyCode(_code);
    if (!mounted) return;

    if (success) {
      if (auth.isNewUser) {
        context.go(Routes.roleSelect);
      }
      // If returning user, GoRouter redirect handles going to feed
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isLoading = auth.state == AuthState.verifying;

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
          'Verify code',
          style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Enter the 6-digit code',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Sent to ${auth.pendingPhone ?? 'your phone'}',
                style: const TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 40),
              PinCodeTextField(
                appContext: context,
                length: 6,
                controller: _controller,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(10),
                  fieldHeight: 52,
                  fieldWidth: 44,
                  activeFillColor: FBLAColors.bgSecondary,
                  inactiveFillColor: FBLAColors.bgSecondary,
                  selectedFillColor: FBLAColors.bgSecondary,
                  activeColor: FBLAColors.primary,
                  inactiveColor: FBLAColors.border,
                  selectedColor: FBLAColors.primary,
                ),
                enableActiveFill: true,
                keyboardType: TextInputType.number,
                onChanged: (value) => setState(() => _code = value),
                onCompleted: (value) {
                  _code = value;
                  _verify();
                },
              ),
              if (auth.error != null) ...[
                const SizedBox(height: 12),
                Text(
                  auth.error!,
                  style: const TextStyle(color: FBLAColors.error, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'Demo: Use code 123456',
                  style: TextStyle(color: FBLAColors.textTertiary, fontSize: 11),
                ),
              ),
              const SizedBox(height: 24),
              FBLAButton(
                text: 'Verify',
                isFullWidth: true,
                isLoading: isLoading,
                onPressed: (_code.length == 6 && !isLoading) ? _verify : null,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    // Resend code
                    context.read<AuthProvider>().sendCode(
                          context.read<AuthProvider>().pendingPhone ?? '',
                        );
                  },
                  child: const Text(
                    'Resend code',
                    style: TextStyle(color: FBLAColors.secondaryBlue),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

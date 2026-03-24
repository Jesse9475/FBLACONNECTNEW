import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../services/i_api_service.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';
import '../../../widgets/fbla_text_field.dart';

class AdvisorCodeScreen extends StatefulWidget {
  const AdvisorCodeScreen({super.key});

  @override
  State<AdvisorCodeScreen> createState() => _AdvisorCodeScreenState();
}

class _AdvisorCodeScreenState extends State<AdvisorCodeScreen> {
  final _controller = TextEditingController();
  bool _verifying = false;
  String? _error;
  Map<String, dynamic>? _result;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final code = _controller.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Enter your advisor code');
      return;
    }
    setState(() { _verifying = true; _error = null; });
    try {
      final api = context.read<IApiService>();
      final result = await api.verifyAdvisorCode(code);
      if (mounted) {
        setState(() { _result = result; _verifying = false; });
        context.push(Routes.advisorVerify, extra: result);
      }
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _verifying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              const Text('Enter your advisor code', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'Your admin will provide this code. It links your account to your school, district, and chapter.',
                style: TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 40),
              FBLATextField(
                controller: _controller,
                label: 'Advisor code',
                placeholder: 'ADV2024',
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _verify(),
              ),
              const SizedBox(height: 4),
              const Text('Demo: Use code ADV2024', style: TextStyle(color: FBLAColors.textTertiary, fontSize: 11)),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: FBLAColors.error, fontSize: 13)),
              ],
              const Spacer(),
              FBLAButton(
                text: 'Verify code',
                isFullWidth: true,
                isLoading: _verifying,
                onPressed: _verifying ? null : _verify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';
import '../../../widgets/fbla_text_field.dart';

class VerifyCredentialsScreen extends StatefulWidget {
  const VerifyCredentialsScreen({super.key});

  @override
  State<VerifyCredentialsScreen> createState() => _VerifyCredentialsScreenState();
}

class _VerifyCredentialsScreenState extends State<VerifyCredentialsScreen> {
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
    final school = extra?['school'] ?? 'Lincoln High School';
    final district = extra?['district_name'] ?? 'WA District 1';
    final chapter = extra?['chapter_name'] ?? 'Westside FBLA';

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
              const Text('Verify your credentials', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'Confirm the information matches your school assignment.',
                style: TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 24),
              // Info cards
              _InfoRow(label: 'School', value: school),
              const SizedBox(height: 12),
              _InfoRow(label: 'District', value: district),
              const SizedBox(height: 12),
              _InfoRow(label: 'Chapter', value: chapter),
              const SizedBox(height: 24),
              FBLATextField(
                controller: _nameController,
                label: 'Your display name',
                placeholder: 'Mr. Davis',
                textInputAction: TextInputAction.done,
              ),
              const Spacer(),
              FBLAButton(
                text: 'Confirm & continue',
                isFullWidth: true,
                onPressed: _nameController.text.isEmpty
                    ? null
                    : () {
                        context.push(Routes.advisorTour);
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: FBLAColors.bgSecondary,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FBLAColors.border, width: 0.5),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: FBLAColors.textSecondary, fontSize: 13)),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}

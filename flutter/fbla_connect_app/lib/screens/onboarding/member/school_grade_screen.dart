import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';
import '../../../widgets/fbla_text_field.dart';
import 'name_avatar_screen.dart';

class SchoolGradeScreen extends StatefulWidget {
  const SchoolGradeScreen({super.key});

  @override
  State<SchoolGradeScreen> createState() => _SchoolGradeScreenState();
}

class _SchoolGradeScreenState extends State<SchoolGradeScreen> {
  final _schoolController = TextEditingController();
  int _selectedGrade = 11;

  @override
  void dispose() {
    _schoolController.dispose();
    super.dispose();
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
              OnboardingHeader(step: 2, total: 5),
              const SizedBox(height: 24),
              const Text('Your school', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Tell us where you go to school.', style: TextStyle(color: FBLAColors.textSecondary)),
              const SizedBox(height: 32),
              FBLATextField(
                controller: _schoolController,
                label: 'School name',
                placeholder: 'Lincoln High School',
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 16),
              const Text('Grade', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
              const SizedBox(height: 8),
              Row(
                children: [9, 10, 11, 12].map((grade) {
                  final isSelected = _selectedGrade == grade;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedGrade = grade),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? FBLAColors.primary : FBLAColors.bgSecondary,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected ? FBLAColors.primary : FBLAColors.border,
                            width: isSelected ? 1.5 : 0.5,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${grade}th',
                          style: TextStyle(
                            color: isSelected ? Colors.white : FBLAColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              FBLAButton(
                text: 'Continue',
                isFullWidth: true,
                onPressed: () => context.push(Routes.memberChapter),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

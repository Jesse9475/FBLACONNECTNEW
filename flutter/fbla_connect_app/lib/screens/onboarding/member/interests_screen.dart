import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';
import 'name_avatar_screen.dart';

const _fblaEvents = [
  'Business Plan', 'Public Speaking', 'Digital Marketing',
  'E-Business', 'Computer Science', 'Marketing',
  'Management', 'Accounting', 'Entrepreneurship',
  'Social Media Strategies', 'Economics', 'Leadership',
  'Banking & Financial Systems', 'Business Law', 'Sales',
];

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final Set<String> _selected = {};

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
              OnboardingHeader(step: 4, total: 5),
              const SizedBox(height: 24),
              const Text('What are your interests?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'Select the FBLA events and topics you\'re interested in.',
                style: TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _fblaEvents.map((event) {
                    final isSelected = _selected.contains(event);
                    return GestureDetector(
                      onTap: () => setState(() {
                        if (isSelected) _selected.remove(event);
                        else _selected.add(event);
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? FBLAColors.primary : FBLAColors.bgSecondary,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? FBLAColors.primary : FBLAColors.border,
                            width: isSelected ? 1.5 : 0.5,
                          ),
                        ),
                        child: Text(
                          event,
                          style: TextStyle(
                            color: isSelected ? Colors.white : FBLAColors.textPrimary,
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              FBLAButton(
                text: 'Continue',
                isFullWidth: true,
                onPressed: () => context.push(Routes.memberTour),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

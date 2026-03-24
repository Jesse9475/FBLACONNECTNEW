import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';

const _slides = [
  _Slide(icon: Icons.campaign_outlined, title: 'Post Announcements', description: 'Share important updates with your entire chapter or district instantly.'),
  _Slide(icon: Icons.people_outline, title: 'Manage Members', description: 'View your members, generate invite codes, and award achievement badges.'),
  _Slide(icon: Icons.event_outlined, title: 'Create Events', description: 'Schedule competitions, workshops, and chapter meetings with built-in RSVP.'),
  _Slide(icon: Icons.bar_chart_outlined, title: 'Track Analytics', description: 'Monitor engagement, event attendance, and member activity at a glance.'),
];

class _Slide {
  final IconData icon;
  final String title;
  final String description;
  const _Slide({required this.icon, required this.title, required this.description});
}

class AdvisorTourScreen extends StatefulWidget {
  const AdvisorTourScreen({super.key});

  @override
  State<AdvisorTourScreen> createState() => _AdvisorTourScreenState();
}

class _AdvisorTourScreenState extends State<AdvisorTourScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _slides.length - 1;
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip', style: TextStyle(color: FBLAColors.textSecondary)),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (i) => setState(() => _currentPage = i),
                  itemBuilder: (_, i) {
                    final slide = _slides[i];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(color: FBLAColors.primary, borderRadius: BorderRadius.circular(24)),
                          child: Icon(slide.icon, size: 48, color: FBLAColors.accent),
                        ),
                        const SizedBox(height: 32),
                        Text(slide.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        Text(slide.description, style: const TextStyle(fontSize: 15, color: FBLAColors.textSecondary, height: 1.5), textAlign: TextAlign.center),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (i) => Container(
                  width: i == _currentPage ? 20 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _currentPage ? FBLAColors.primary : FBLAColors.bgTertiary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                )),
              ),
              const SizedBox(height: 32),
              FBLAButton(
                text: isLast ? 'Start managing your chapter!' : 'Next',
                isFullWidth: true,
                onPressed: isLast
                    ? _finish
                    : () => _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _finish() {
    context.read<AuthProvider>().completeOnboarding({'onboarding_done': true});
    context.go(Routes.feed);
  }
}
